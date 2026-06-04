<#
.SYNOPSIS
  番茄钟桌面应用启动器
.DESCRIPTION
  以独立应用窗口模式（无地址栏、无标签页）打开番茄钟 HTML 文件。
  优先使用 Microsoft Edge，如不可用则尝试 Chrome，最后使用默认浏览器。
  窗口大小固定为 480x680，适合番茄钟的界面布局。
.NOTES
  作者: Claude Code 生成
  日期: 2026-06-04
#>

# 获取脚本所在目录下的 pomodoro.html 的完整路径
$htmlPath = Join-Path $PSScriptRoot "pomodoro.html"

# 检查 HTML 文件是否存在
if (-not (Test-Path $htmlPath)) {
    Write-Host "错误：找不到 pomodoro.html 文件！" -ForegroundColor Red
    Write-Host "请确保该文件与启动脚本在同一目录下。" -ForegroundColor Yellow
    Read-Host "按 Enter 键退出"
    exit 1
}

# 将文件路径转为 file:// URI 格式
$fileUri = "file:///" + ($htmlPath -replace '\\', '/')

Write-Host "正在启动番茄钟..." -ForegroundColor Green

# 尝试使用 Microsoft Edge 的 --app 模式（Windows 自带，无需额外安装）
# --app 模式会隐藏地址栏、书签栏，让网页看起来像一个原生应用
$edgePath = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
if (-not (Test-Path $edgePath)) {
    $edgePath = "C:\Program Files\Microsoft\Edge\Application\msedge.exe"
}

if (Test-Path $edgePath) {
    # Edge 可用：以 app 模式启动，窗口大小适合番茄钟
    Start-Process -FilePath $edgePath -ArgumentList @(
        "--app=$fileUri",
        "--window-size=480,680",
        "--new-window"
    )
    Write-Host "已通过 Microsoft Edge 应用模式启动" -ForegroundColor Cyan
}
else {
    # 尝试 Chrome
    $chromePath = "C:\Program Files\Google\Chrome\Application\chrome.exe"
    if (-not (Test-Path $chromePath)) {
        $chromePath = "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
    }

    if (Test-Path $chromePath) {
        # Chrome 可用：以 app 模式启动
        Start-Process -FilePath $chromePath -ArgumentList @(
            "--app=$fileUri",
            "--window-size=480,680",
            "--new-window"
        )
        Write-Host "已通过 Google Chrome 应用模式启动" -ForegroundColor Cyan
    }
    else {
        # 都没有就用默认浏览器打开
        Write-Host "未找到 Edge 或 Chrome，使用默认浏览器打开..." -ForegroundColor Yellow
        Start-Process -FilePath $fileUri
    }
}

Write-Host "番茄钟已启动！" -ForegroundColor Green
