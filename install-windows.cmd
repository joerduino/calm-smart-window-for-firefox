@echo off
rem Installs Calm Smart Window into Firefox on Windows. See README.md.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-windows.ps1" %*
pause
