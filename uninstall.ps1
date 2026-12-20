$ErrorActionPreference = "Stop"

$lnk = Join-Path ([Environment]::GetFolderPath("Startup")) "WSL Keepalive.lnk"
if (Test-Path $lnk) {
    Remove-Item $lnk
    Write-Host "Removed startup shortcut: $lnk"
} else {
    Write-Host "Startup shortcut not found."
}

$procs = Get-CimInstance Win32_Process |
    Where-Object { $_.Name -in @("wsl.exe", "conhost.exe") -and $_.CommandLine -like "*sleep infinity*" }
foreach ($p in $procs) { Stop-Process -Id $p.ProcessId -Force -ErrorAction SilentlyContinue }
Write-Host "Stopped $(@($procs).Count) keepalive process(es)."
