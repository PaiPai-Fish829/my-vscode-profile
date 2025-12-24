param(
    [ValidateSet("frontend","backend","fullstack")]
    [string]$Profile = "fullstack"
)

# 1. 复制 settings.json 到 VS Code 用户目录
$VSCodeUserPath = "$env:APPDATA\Code\User"
$ProfileSettings = ".\profiles\$Profile\settings.json"
Copy-Item -Path $ProfileSettings -Destination "$VSCodeUserPath\settings.json" -Force
Write-Host "Settings switched to $Profile profile."

# 2. 安装扩展
.\install-extensions.ps1 -ProfilePath ".\profiles\$Profile"

# 3. 可选：切换 pyenv Python 版本
$PyenvFile = ".\pyenv\pyenv-version-$Profile.txt"
if (Test-Path $PyenvFile) {
    $version = Get-Content $PyenvFile
    pyenv global $version
    Write-Host "Python version set to $version for $Profile profile."
}

Write-Host "$Profile profile is ready!"
