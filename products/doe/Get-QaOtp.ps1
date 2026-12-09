<#
.SYNOPSIS
  Reads the latest QA OTP for one onboarding. Windows login. QA host only.

.EXAMPLE
  .\Get-QaOtp.ps1 -OnboardingId 92b1dcda-47c1-4da3-961d-f1447550aee2
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$OnboardingId
)

$ErrorActionPreference = "Stop"
if ($OnboardingId -notmatch '^[0-9a-fA-F-]{36}$') { throw "OnboardingId must be a GUID." }

$cs = "Server=RDRE1-QDBBEC02,5100;Database=Msvc_Onboarding;Integrated Security=True;Encrypt=True;TrustServerCertificate=True;Connect Timeout=20;"
$conn = New-Object System.Data.SqlClient.SqlConnection $cs
$conn.Open()
try {
    $cmd = $conn.CreateCommand()
    $cmd.CommandTimeout = 30
    $cmd.CommandText = @"
SELECT LastOtpCodeIssued, OtpCodeTypeId, LastOtpCodeIssuedDateTime,
       OtpCodeValidationAttempts, LastOtpCodeValidationAttemptResult, LastOtpCodeValidationAttemptDateTime
FROM OTP
WHERE UserId IN (SELECT Id FROM dbo.[User] WHERE OnboardingId = @id)
ORDER BY LastOtpCodeIssuedDateTime DESC
"@
    $null = $cmd.Parameters.Add("@id", [System.Data.SqlDbType]::UniqueIdentifier)
    $cmd.Parameters["@id"].Value = [guid]$OnboardingId
    $r = $cmd.ExecuteReader()
    $n = 0
    while ($r.Read()) {
        $n++
        [pscustomobject]@{
            OnboardingId = $OnboardingId
            LastOtpCodeIssued = $r["LastOtpCodeIssued"]
            OtpCodeTypeId = $r["OtpCodeTypeId"]
            Issued = $r["LastOtpCodeIssuedDateTime"]
            Attempts = $r["OtpCodeValidationAttempts"]
            Result = $r["LastOtpCodeValidationAttemptResult"]
            Attempted = $r["LastOtpCodeValidationAttemptDateTime"]
        }
    }
    $r.Close()
    if ($n -eq 0) { Write-Output "No OTP row for $OnboardingId" }
}
finally {
    $conn.Close()
}
