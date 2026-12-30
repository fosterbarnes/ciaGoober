#requires -Version 7.0
param([Alias('h')][switch]$Help, [Parameter(ValueFromRemainingArguments)][string[]]$AppArguments)
if ($Help) {
    Write-Host @'
run.ps1 [app arguments]: makes a debug build and runs it.
r or up arrow rebuilds and restarts, q quits. If the app was already open, that copy is closed once
the build works, and opened again at the end.
'@
    return
}
. "$PSScriptRoot/helpers/scriptHelper.ps1"
trap { closeOut $_; break }
. "$PSScriptRoot/helpers/buildHelper.ps1"
syncVersion
$architecture = getHostArchitecture
runApp -App "$repoRoot/src/ciaGoober/bin/$architecture/Debug/net10.0-windows/$exeName" -Arguments $AppArguments -Build {
    Write-Host "=== building $projectName $versionContents ==="
    runNativeCommand dotnet @('build', $csproj, '-c', 'Debug', "-p:Platform=$architecture", '--nologo', '-v', 'quiet') 'Debug build'
}
closeOut -Seconds 0
