@echo off
rem Aazhni portable: run from a USB stick or any folder. Data stays in .\data
rem This window is Aazhni: keep it open (minimise it). If the port is busy,
rem Aazhni asks for another one here. The screen opens full screen in Edge.
cd /d "%~dp0\.."
title Aazhni
aazhni-windows-amd64.exe -data data -open kiosk
pause
