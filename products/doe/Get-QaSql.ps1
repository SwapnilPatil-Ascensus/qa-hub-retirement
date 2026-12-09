<#
.SYNOPSIS
  Read-only QA checks against Msvc_Onboarding. Windows login. QA host only.

.EXAMPLE
  .\Get-QaSql.ps1 -Action Ping
  .\Get-QaSql.ps1 -Action Otp -OnboardingId 5570ba26-d00f-4211-97c7-fab7f1c84a4a
  .\Get-QaSql.ps1 -Action Onboarding -OnboardingId 5570ba26-d00f-4211-97c7-fab7f1c84a4a
#>
param(
    [ValidateSet("Ping", "Otp", "Onboarding")]
    [string]$Action = "Otp",
    [string]$OnboardingId
)

$ErrorActionPreference = "Stop"
if ($Action -ne "Ping") {
    if ($OnboardingId -notmatch '^[0-9a-fA-F-]{36}$') { throw "OnboardingId must be a GUID." }
}

$cs = "Server=RDRE1-QDBBEC02,5100;Database=Msvc_Onboarding;Integrated Security=True;Encrypt=True;TrustServerCertificate=True;Connect Timeout=20;"
$conn = New-Object System.Data.SqlClient.SqlConnection $cs
$conn.Open()
try {
    $cmd = $conn.CreateCommand()
    $cmd.CommandTimeout = 30
    if ($Action -eq "Ping") {
        $cmd.CommandText = "SELECT DB_NAME() AS DbName, @@SERVERNAME AS ServerName, SUSER_SNAME() AS LoginName"
    } elseif ($Action -eq "Otp") {
        $cmd.CommandText = @"
SELECT LastOtpCodeIssued, OtpCodeTypeId, LastOtpCodeIssuedDateTime,
       OtpCodeValidationAttempts, LastOtpCodeValidationAttemptResult, LastOtpCodeValidationAttemptDateTime
FROM OTP
WHERE UserId IN (SELECT Id FROM dbo.[User] WHERE OnboardingId = @id)
ORDER BY LastOtpCodeIssuedDateTime DESC
"@
    } else {
        $cmd.CommandText = @"
SELECT Id, PlanType, PlanId, UpdatedDateTime, IsCancelled, IsTestPlan
FROM Onboarding
WHERE Id = @id
"@
    }
    if ($Action -ne "Ping") {
        $null = $cmd.Parameters.Add("@id", [System.Data.SqlDbType]::UniqueIdentifier)
        $cmd.Parameters["@id"].Value = [guid]$OnboardingId
    }
    $r = $cmd.ExecuteReader()
    $table = New-Object System.Data.DataTable
    $table.Load($r)
    if ($table.Rows.Count -eq 0) { Write-Output "No rows." }
    else { $table | Format-Table -AutoSize | Out-String -Width 200 }
}
finally {
    $conn.Close()
}
