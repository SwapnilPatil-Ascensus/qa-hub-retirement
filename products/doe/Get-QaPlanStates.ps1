<#
.SYNOPSIS
  Read-only. Lists recent DOE plans in QA and whether each one reached Final.
  Windows login. QA host only. Prints no personal data and no OTP.

.DESCRIPTION
  Final with 4 documents means the sponsor finished and the Welcome mail was sent
  (checked by mail for 536670, 541357, 541359). Anything else stopped earlier. The
  script does not say why. Group 2.2 plans (Sales Portal, offering "Dynamic:Ascensus")
  have a blank CurrentState and ArkPlanId. Their plan id is in Onboarding.PlanId, so
  the script falls back to it, and a blank state with 4 documents counts as Complete.
  The 4-document rule was checked on Group 1, State Farm (5), and Group 2.2 only.
  It was not checked on a finished BAML or ShareBuilder plan. BAML plan 540563 has
  3 documents and stopped at Funding, so "Not final" is right for it, but a finished
  BAML plan may show a different count.

.EXAMPLE
  .\Get-QaPlanStates.ps1                        # last 48 hours
  .\Get-QaPlanStates.ps1 -SinceHours 8
  .\Get-QaPlanStates.ps1 -FromPlan 541160 -ToPlan 541400
  .\Get-QaPlanStates.ps1 -FromPlan 541350 -ToPlan 541400 -NotFinalOnly
#>
param(
    [int]$SinceHours = 48,
    [int]$FromPlan = 0,
    [int]$ToPlan = 0,
    [switch]$NotFinalOnly
)

$ErrorActionPreference = "Stop"
$byRange = ($FromPlan -gt 0 -and $ToPlan -ge $FromPlan)
if (($FromPlan -gt 0 -or $ToPlan -gt 0) -and -not $byRange) { throw "Pass both -FromPlan and -ToPlan, with ToPlan >= FromPlan." }

$cs = "Server=RDRE1-QDBBEC02,5100;Database=Msvc_Onboarding;Integrated Security=True;Encrypt=True;TrustServerCertificate=True;Connect Timeout=20;"
$conn = New-Object System.Data.SqlClient.SqlConnection $cs
$conn.Open()
try {
    $cmd = $conn.CreateCommand()
    $cmd.CommandTimeout = 60
    $where = if ($byRange) {
        "TRY_CAST(COALESCE(NULLIF(s.ArkPlanId,''), NULLIF(o.PlanId,'')) AS int) BETWEEN @from AND @to"
    } else {
        "o.InsertedDateTime >= DATEADD(HOUR, -@hours, GETDATE())"
    }
    $cmd.CommandText = @"
SELECT COALESCE(NULLIF(s.ArkPlanId,''), NULLIF(o.PlanId,'')) AS PlanId,
       o.ProductOfferingKey AS Offering,
       s.CurrentState,
       o.UpdatedDateTime AS Updated,
       (SELECT COUNT(*) FROM Document d WHERE d.OnboardingId = o.Id) AS Docs,
       o.IsCancelled,
       o.Id AS OnboardingId
FROM Onboarding o
LEFT JOIN OnboardingState s ON s.OnboardingId = o.Id
WHERE $where
ORDER BY o.InsertedDateTime
"@
    if ($byRange) {
        $null = $cmd.Parameters.Add("@from", [System.Data.SqlDbType]::Int); $cmd.Parameters["@from"].Value = $FromPlan
        $null = $cmd.Parameters.Add("@to", [System.Data.SqlDbType]::Int);   $cmd.Parameters["@to"].Value = $ToPlan
    } else {
        $null = $cmd.Parameters.Add("@hours", [System.Data.SqlDbType]::Int); $cmd.Parameters["@hours"].Value = $SinceHours
    }
    $table = New-Object System.Data.DataTable
    $table.Load($cmd.ExecuteReader())

    $rows = foreach ($r in $table.Rows) {
        $blank = [string]::IsNullOrEmpty($r.CurrentState)
        $final = (($r.CurrentState -eq "Final" -or $blank) -and [int]$r.Docs -ge 4)
        [pscustomobject]@{
            PlanId       = $r.PlanId
            Offering     = $r.Offering
            State        = if ([string]::IsNullOrEmpty($r.CurrentState)) { "(blank)" } else { $r.CurrentState }
            Docs         = $r.Docs
            Verdict      = if ($final) { "Complete" } else { "Not final" }
            Cancelled    = $r.IsCancelled
            Updated      = $r.Updated
            OnboardingId = $r.OnboardingId
        }
    }
    if ($NotFinalOnly) { $rows = $rows | Where-Object { $_.Verdict -eq "Not final" } }
    if (-not $rows) { Write-Output "No rows." } else { $rows | Format-Table -AutoSize | Out-String -Width 260 }
}
finally {
    $conn.Close()
}
