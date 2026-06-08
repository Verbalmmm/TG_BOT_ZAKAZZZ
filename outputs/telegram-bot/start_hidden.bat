@echo off
setlocal
cd /d "%~dp0"

if not exist "logs" mkdir "logs"

start "Telegram Bot" /min cmd /c ""%~dp0run_bot.bat" > "%~dp0logs\bot.log" 2>&1"

