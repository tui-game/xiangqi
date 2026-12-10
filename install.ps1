# One-line installer for Terminal Xiangqi (https://github.com/tui-game/xiangqi)
# Downloads the prebuilt native Windows executable from GitHub Releases (no Python required).
#
# Usage:
#   irm https://raw.githubusercontent.com/tui-game/xiangqi/main/install.ps1 | iex
$ErrorActionPreference = "Stop"

$Repo = "tui-game/xiangqi"
$Asset = "xq-windows-x64.zip"
$Version = if ($env:XQ_VERSION) { $env:XQ_VERSION } else { "latest" }
$InstallDir = if ($env:XQ_INSTALL_DIR) { $env:XQ_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA "xq" }

if ($Version -eq "latest") {
    $Url = "https://github.com/$Repo/releases/latest/download/$Asset"
} else {
    $Url = "https://github.com/$Repo/releases/download/$Version/$Asset"
}

if ($env:XQ_MIRROR) {
    $Url = "$($env:XQ_MIRROR.TrimEnd('/'))/$Url"
}

$TmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ("xq_install_" + [System.Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $TmpDir | Out-Null

try {
    $ZipPath = Join-Path $TmpDir $Asset
    Write-Host "==> 正在下载 $Asset..." -ForegroundColor Cyan
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $Url -OutFile $ZipPath -UseBasicParsing

    Expand-Archive -Path $ZipPath -DestinationPath $TmpDir -Force
    New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

    $TargetExe = Join-Path $InstallDir "xq.exe"
    Move-Item -Path (Join-Path $TmpDir "xq.exe") -Destination $TargetExe -Force

    $UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
    $PathParts = @()
    if ($UserPath) {
        $PathParts = $UserPath -split ";" | Where-Object { $_ -ne "" }
    }
    if ($PathParts -notcontains $InstallDir) {
        $NewUserPath = ($PathParts + $InstallDir) -join ";"
        [Environment]::SetEnvironmentVariable("Path", $NewUserPath, "User")
    }
    if (($env:Path -split ";") -notcontains $InstallDir) {
        $env:Path = "$InstallDir;$env:Path"
    }

    Write-Host ""
    Write-Host "安装成功: $TargetExe" -ForegroundColor Green
    Write-Host "推荐使用 Windows Terminal 运行：" -ForegroundColor Cyan
    Write-Host "  xq                         # 单机人机对弈（默认摸鱼暗黑主题）"
    Write-Host "  xq --host --name 你的昵称   # 开设联机棋室（双人联机 / AI 补位）"
    Write-Host "  xq --lan  --name 你的昵称   # 自动加入同局域网棋室"
} finally {
    Remove-Item -Path $TmpDir -Recurse -Force -ErrorAction SilentlyContinue
}
