<#
.SYNOPSIS
  创建番茄钟桌面快捷方式
.DESCRIPTION
  在用户桌面上创建一个番茄钟快捷方式，双击即可启动。
  快捷方式指向启动番茄钟.vbs，实现无窗口静默启动。
#>

# 桌面路径
$desktop = [Environment]::GetFolderPath("Desktop")

# VBS 启动器路径
$vbsPath = Join-Path $PSScriptRoot "启动番茄钟.vbs"

if (-not (Test-Path $vbsPath)) {
    Write-Host "错误：找不到 启动番茄钟.vbs" -ForegroundColor Red
    Read-Host "按 Enter 退出"
    exit 1
}

# 快捷方式保存路径
$shortcutPath = Join-Path $desktop "番茄钟.lnk"

# 使用 WScript.Shell 创建快捷方式
$wsShell = New-Object -ComObject WScript.Shell
$shortcut = $wsShell.CreateShortcut($shortcutPath)
$shortcut.TargetPath = $vbsPath
$shortcut.WorkingDirectory = $PSScriptRoot
$shortcut.IconLocation = "shell32.dll,28"  # 使用系统时钟图标
$shortcut.Description = "番茄钟 - 专注工作计时器"
$shortcut.Save()

Write-Host "桌面快捷方式已创建：$shortcutPath" -ForegroundColor Green
Write-Host "双击桌面上的「番茄钟」图标即可启动！" -ForegroundColor Cyan
