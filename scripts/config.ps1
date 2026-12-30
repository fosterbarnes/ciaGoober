# bannertool.exe and makerom.exe are x64 builds.
$supportedTargets = 'Windows-x64'
$projectType = 'Published'
$targets = @{ Windows = 'x64' }
$packages = @{ Windows = 'installer', 'zip' }
$projectName = 'ciaGoober'
$repoName = 'ciaGoober'
$appPublisher = 'fosterbarnes'
$exeName = 'ciaGoober.exe'
# Never change it: updates would install as a second app.
$appId = '{F98559B7-1963-4643-A378-8737B1D9331A}'
$installFolder = '{userappdata}\ciaGoober'
$csproj = "$repoRoot/src/ciaGoober/ciaGoober.csproj"
$testsCsproj = "$repoRoot/src/ciaGooberTests/ciaGooberTests.csproj"
