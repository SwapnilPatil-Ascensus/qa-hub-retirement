<#
.SYNOPSIS
  Builds Unqork QA URLs from an investment GUID (no portal token).
.DESCRIPTION
  Default IST entry when secure-qa / SecAuth is flaky: POST investments, take investmentId,
  open retsupport-qax with style ist-ascensus. Never writes tokens.
.EXAMPLE
  .\Get-IstDeepLink.ps1 -InvestmentId b87c1b53-05a2-491b-ad48-d27644d4b201 -Route FundLineup
  .\Get-IstDeepLink.ps1 -InvestmentId d03ef472-9626-4bc5-a00d-58038d767d45 -Route LoadingPage
#>
param(
  [Parameter(Mandatory)]
  [string]$InvestmentId,
  [ValidateSet('FundLineup', 'LoadingPage')]
  [string]$Route = 'LoadingPage'
)
$ErrorActionPreference = 'Stop'
$base = 'https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus'
$role = 'userRole=Advisor'
$arcFund = '6b1b1c5104a2a1493d35942c'
$hash = switch ($Route) {
  'FundLineup' { "#/workflow/ist/istfundlineupopenarc/submission/$arcFund?investmentId=$InvestmentId&$role" }
  'LoadingPage' { "#/workflow/ist/loadingpage?investmentId=$InvestmentId&$role" }
}
$url = $base + $hash
[pscustomobject]@{
  Route        = $Route
  InvestmentId = $InvestmentId
  Url          = $url
}
$url