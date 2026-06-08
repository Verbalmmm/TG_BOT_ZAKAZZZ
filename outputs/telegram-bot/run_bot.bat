@echo off
setlocal
cd /d "%~dp0"

if not exist ".env" (
  copy ".env.example" ".env" >nul
  echo Created .env. Paste your Telegram token into it, then run this file again.
  pause
  exit /b 1
)

findstr /C:"replace_this_with_your_bot_token" ".env" >nul
if %errorlevel%==0 (
  echo Paste your real Telegram token into .env, then run this file again.
  pause
  exit /b 1
)

if not exist ".venv\Scripts\python.exe" (
  if exist "%LOCALAPPDATA%\Programs\Python\Python313\python.exe" (
    "%LOCALAPPDATA%\Programs\Python\Python313\python.exe" -m venv .venv
  ) else if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" (
    "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" -m venv .venv
  ) else (
    echo Python was not found. Install Python 3.12+ and run this file again.
    pause
    exit /b 1
  )
)

".venv\Scripts\python.exe" -m pip install -r requirements.txt
echo Bot is starting. Close this window to stop it.
".venv\Scripts\python.exe" bot.py
pause

