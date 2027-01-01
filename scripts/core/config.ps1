# Everything the scripts need to know about this app.
$projectName = 'ciaGoober'
$repoName = 'ciaGoober'
$appPublisher = 'fosterbarnes'
$projectType = 'Published' # 'Published' makes GitHub releases. pushRelease.ps1 offers to turn it on.
$architectures = @('x64') # bannertool.exe and makerom.exe are x64 builds.
$appId = '{F98559B7-1963-4643-A378-8737B1D9331A}' # Never change it after a release: updates would install as a second app.

$csproj = "$repoRoot/src/$projectName/$projectName.csproj"

# --- How the app is compiled

function buildDebugApp($Architecture) {
    runNativeCommand dotnet @('build', $csproj, '-c', 'Debug', "-p:Platform=$Architecture", '--nologo', '-v', 'quiet') "$Architecture debug build"
}

function getDebugApp($Architecture) { "$repoRoot/src/$projectName/bin/$Architecture/Debug/net10.0-windows/$projectName.exe" }

function buildReleaseApp($Architecture, $Folder) {
    runNativeCommand dotnet @(
        'publish', $csproj, '-c', 'Release', "-p:Platform=$Architecture", '-r', "win-$Architecture", '--no-self-contained'
        '-p:PublishReadyToRun=true', '--nologo', '-v', 'quiet', '-o', $Folder
    ) "$Architecture release build"
    # SkiaSharp brings its own debug file.
    Remove-Item "$Folder/*.pdb"
}

# What check.ps1 does. Warnings count as errors.
function checkApp($Architecture) {
    runNativeCommand dotnet @('build', $csproj, '-c', 'Debug', "-p:Platform=$Architecture", '--nologo', '-v', 'quiet', '-warnaserror') "$Architecture check"
    runNativeCommand dotnet @('test', "$repoRoot/src/ciaGooberTests/ciaGooberTests.csproj", '--nologo', '-v', 'quiet') 'Tests'
}
