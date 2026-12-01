@echo off
rem Aazhni portable: run from a USB stick or any folder. Data stays in .\data
rem This window is Aazhni: keep it open (minimise it). If the port is busy,
rem Aazhni asks for another one here. The screen opens as saved in Settings
rem (Startup & display); start-windows.bat --kiosk or --window overrides it.
cd /d "%~dp0\.."
title Aazhni
set MODE=
if /i "%~1"=="--kiosk" set MODE=-open kiosk
if /i "%~1"=="--window" set MODE=-open window
aazhni-windows-amd64.exe -data data %MODE%
pause
