param([string]$Distro = "")
$ErrorActionPreference = "Stop"

$wsl = Join-Path $env:SystemRoot "System32\wsl.exe"
$conhost = Join-Path $env:SystemRoot "System32\conhost.exe"
if (-not (Test-Path $wsl)) { throw "wsl.exe not found. Install WSL first." }

$lnk = Join-Path ([Environment]::GetFolderPath("Startup")) "WSL Keepalive.lnk"
$distroArgs = if ($Distro) { "-d $Distro " } else { "" }

$shortcut = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
$shortcut.TargetPath = $conhost
$shortcut.Arguments = "--headless `"$wsl`" ${distroArgs}--exec sleep infinity"
$shortcut.WindowStyle = 7
$shortcut.Description = "Boot WSL at logon and keep it running"
$shortcut.Save()
Write-Host "Created startup shortcut: $lnk"

$running = Get-CimInstance Win32_Process |
    Where-Object { $_.Name -eq "wsl.exe" -and $_.CommandLine -like "*sleep infinity*" }
if ($running) {
    Write-Host "Keepalive is already running."
} else {
    Start-Process -FilePath $lnk
    Write-Host "Started keepalive now."
}
