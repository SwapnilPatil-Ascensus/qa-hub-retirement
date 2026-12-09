$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
dotnet run --project .\IstStudio\IstStudio.csproj --urls http://localhost:5088
