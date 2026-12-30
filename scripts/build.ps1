#requires -Version 7.0
param(
    [Parameter(Position=0)]$Target,
    [Parameter(ValueFromRemainingArguments)][object[]]$More,
    [Alias('h')][switch]$Help
)
if ($Help) { Write-Host 'build.ps1 [targets separated by spaces]  Build release binaries in publish/build/. Default is native. Examples: x64 arm64, Windows, Linux-x64, all.'; return }
. "$PSScriptRoot/helpers/scriptHelper.ps1"
trap { closeOut $_; break }
. "$PSScriptRoot/helpers/buildHelper.ps1"

function buildTarget($Architecture) {
    $folder = "$buildFolder/windows-$Architecture"
    deleteDir $folder
    runNativeCommand dotnet @(
        'publish', $csproj, '-c', 'Release', "-p:Platform=$Architecture", '-r', "win-$Architecture", '--no-self-contained'
        '-p:PublishReadyToRun=true', '-o', $folder
    ) "$Architecture build"
    # SkiaSharp brings its own debug file.
    Remove-Item "$folder/*.pdb"
}

$selected = @(selectTargets $PSBoundParameters)
assertBuildTools $selected
syncVersion
foreach ($arch in localArchitectures $selected) {
    Write-Host "=== building $projectName $versionContents $arch ==="
    buildTarget $arch
}
invokeRemoteTargets $selected build
closeOut
