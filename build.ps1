param(
    [string]$TomcatHome = "",
    [string]$ProjectName = "FoodOrderingSystem"
)

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$srcDir = Join-Path $projectRoot "src"
$webappDir = Join-Path $projectRoot "webapp"
$classesDir = Join-Path $webappDir "WEB-INF\classes"
$libDir = Join-Path $webappDir "WEB-INF\lib"
$jdbcSource = Join-Path $projectRoot "lib\mysql-connector.jar"

if (-not $TomcatHome) {
    if ($env:TOMCAT_HOME) {
        $TomcatHome = $env:TOMCAT_HOME
    } elseif ($env:CATALINA_HOME) {
        $TomcatHome = $env:CATALINA_HOME
    }
}

if (-not $TomcatHome) {
    throw "Set TOMCAT_HOME or pass -TomcatHome to locate servlet-api.jar."
}

$servletApi = Join-Path $TomcatHome "lib\servlet-api.jar"
if (-not (Test-Path $servletApi)) {
    throw "servlet-api.jar not found at: $servletApi"
}

if (-not (Test-Path $jdbcSource)) {
    throw "MySQL connector jar missing at: $jdbcSource"
}

$jdbcInfo = Get-Item $jdbcSource
if ($jdbcInfo.Length -eq 0) {
    throw "MySQL connector jar is empty. Replace lib\mysql-connector.jar with a valid jar."
}

New-Item -ItemType Directory -Force -Path $classesDir, $libDir | Out-Null
Get-ChildItem -Path $classesDir -Recurse -File -ErrorAction SilentlyContinue | Remove-Item -Force

$javaFiles = Get-ChildItem -Path $srcDir -Recurse -Filter *.java | Select-Object -ExpandProperty FullName
if (-not $javaFiles) {
    throw "No Java source files found under src\"
}

$classpath = "$servletApi;$jdbcSource"
javac -encoding UTF-8 -cp $classpath -d $classesDir $javaFiles

Copy-Item -Force $jdbcSource (Join-Path $libDir "mysql-connector.jar")

Write-Host "Build completed."
Write-Host "Classes generated in: $classesDir"
Write-Host "JDBC jar copied to: $libDir"
