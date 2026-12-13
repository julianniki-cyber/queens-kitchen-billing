@echo off
title Uninstall Queen's Kitchen Billing
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0uninstall.ps1"
echo.
pause
