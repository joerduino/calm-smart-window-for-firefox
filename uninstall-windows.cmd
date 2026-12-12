@echo off
rem Removes Calm Smart Window from Firefox on Windows. See README.md.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-windows.ps1" -Uninstall %*
pause
