# 批量安装 extensions.json 中的插件
param(
    [string]$ProfilePath = "profiles/fullstack"
)

$extensionsFile = Join-Path $ProfilePath "extensions.json"
$extensions = Get-Content $extensionsFile | ConvertFrom-Json

foreach ($ext in $extensions) {
    code --install-extension $ext
}
Write-Host "All extensions installed for profile $ProfilePath"
