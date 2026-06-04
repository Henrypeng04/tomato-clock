' ============================================================
' 番茄钟 - 无窗口静默启动器
'
' 双击此文件即可启动番茄钟，不会弹出命令行黑窗口。
' 内部调用 PowerShell 启动脚本完成实际工作。
'
' 使用方法：直接双击此 .vbs 文件即可
' ============================================================

' 创建 WScript Shell 对象，用于执行命令
Set objShell = CreateObject("WScript.Shell")

' 获取当前 VBS 脚本所在的目录路径
scriptDir = objShell.CurrentDirectory

' 拼接 PowerShell 启动脚本的完整路径
ps1Path = scriptDir & "\启动番茄钟.ps1"

' 构建执行命令：
' -ExecutionPolicy Bypass：临时绕过 PowerShell 执行策略限制
' -NoProfile：不加载用户配置文件，加快启动速度
' -WindowStyle Hidden：隐藏 PowerShell 窗口
' -File：指定要执行的脚本文件
command = "powershell.exe -ExecutionPolicy Bypass -NoProfile -WindowStyle Hidden -File """ & ps1Path & """"

' 执行命令（第二个参数 0 表示隐藏窗口）
objShell.Run command, 0, False

' 释放对象
Set objShell = Nothing
