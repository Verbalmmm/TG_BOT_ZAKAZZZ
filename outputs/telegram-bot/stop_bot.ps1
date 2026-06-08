$ErrorActionPreference = "SilentlyContinue"

$projectPath = (Resolve-Path ".").Path

$processes = Get-CimInstance Win32_Process |
    Where-Object {
        $_.Name -eq "python.exe" -and
        $_.CommandLine -like "*bot.py*" -and
        $_.CommandLine -like "*$projectPath*"
    }

if (-not $processes) {
    Write-Host "Telegram bot is not running from this folder."
    exit 0
}

foreach ($process in $processes) {
    Stop-Process -Id $process.ProcessId -Force
    Write-Host "Stopped bot process $($process.ProcessId)."
}

