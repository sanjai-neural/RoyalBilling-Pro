@echo off
rem BACKUP launcher only - use this if "Start Billing.bat" is blocked by
rem Windows SmartScreen and you haven't been able to allow it yet.
rem This opens the app the old way: each browser keeps its OWN separate
rem data (no sharing between Safari/Chrome/Edge), but it always works.
set "B=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%B%" set "B=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not exist "%B%" set "B=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%B%" set "B=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%B%" (echo Microsoft Edge or Google Chrome not found. & pause & exit /b)
set "U=%~dp0billing.html"
set "U=%U:\=/%"
start "" "%B%" --app="file:///%U%" --user-data-dir="%LOCALAPPDATA%\RoyalBilling" --no-first-run --window-size=1366,820
