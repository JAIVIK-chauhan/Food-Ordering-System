param(
    [string]$TomcatHome = "",
    [string]$ProjectName = "FoodOrderingSystem"
)

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$webappSource = Join-Path $projectRoot "webapp"

if (-not $TomcatHome) {
    if ($env:TOMCAT_HOME) {
        $TomcatHome = $env:TOMCAT_HOME
    } elseif ($env:CATALINA_HOME) {
        $TomcatHome = $env:CATALINA_HOME
    }
}

if (-not $TomcatHome) {
    throw "Set TOMCAT_HOME or pass -TomcatHome."
}

$webappsDir = Join-Path $TomcatHome "webapps"
$targetDir = Join-Path $webappsDir $ProjectName

if (-not (Test-Path $webappsDir)) {
    throw "Tomcat webapps directory not found: $webappsDir"
}

if (Test-Path $targetDir) {
    Remove-Item -Recurse -Force $targetDir
}

Copy-Item -Recurse -Force $webappSource $targetDir
Write-Host "Deployment copied to: $targetDir"
