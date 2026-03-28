param(
    [string]$TomcatHome = "C:\Users\Jaivik\Downloads\apache-tomcat-10.1.31 (1)\apache-tomcat-10.1.31",
    [string]$JavaHome = "C:\Program Files\Java\jdk-21"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $TomcatHome)) {
    throw "Tomcat path not found: $TomcatHome"
}

if (-not (Test-Path $JavaHome)) {
    throw "Java path not found: $JavaHome"
}

$env:JAVA_HOME = $JavaHome
$env:JRE_HOME = ""
$env:CATALINA_HOME = $TomcatHome
$env:CATALINA_BASE = $TomcatHome

& "$TomcatHome\bin\catalina.bat" start
Write-Host "Tomcat start command executed."
