$ErrorActionPreference = "Stop"

$python = $null

if (Get-Command py -ErrorAction SilentlyContinue) {
    $python = "py"
} elseif (Get-Command python -ErrorAction SilentlyContinue) {
    $python = "python"
} elseif (Test-Path "$env:LOCALAPPDATA\Programs\Python\Python313\python.exe") {
    $python = "$env:LOCALAPPDATA\Programs\Python\Python313\python.exe"
} elseif (Test-Path "$env:LOCALAPPDATA\Programs\Python\Python312\python.exe") {
    $python = "$env:LOCALAPPDATA\Programs\Python\Python312\python.exe"
} else {
    Write-Host "Python is not installed or is not available in PATH."
    Write-Host "Install Python 3.12+ from https://www.python.org/downloads/ and run this script again."
    exit 1
}

if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host "Created .env from .env.example."
    Write-Host "Paste your Telegram token into .env, then run this script again."
    exit 1
}

$envContent = Get-Content ".env" -Raw
if ($envContent -match "replace_this_with_your_bot_token") {
    Write-Host "Paste your real Telegram token into .env, then run this script again."
    exit 1
}

if (-not (Test-Path ".venv")) {
    & $python -m venv .venv
}

& ".\.venv\Scripts\Activate.ps1"
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python bot.py
