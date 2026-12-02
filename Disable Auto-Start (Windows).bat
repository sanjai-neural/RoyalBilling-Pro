@echo off
rem Stops Royal Billing from opening automatically at login.
rem Your bills and data are NOT touched.
setlocal
for /f "usebackq delims=" %%D in (`powershell -NoProfile -Command "[Environment]::GetFolderPath('Startup')"`) do set "STARTUP=%%D"
if not defined STARTUP set "STARTUP=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"

if exist "%STARTUP%\Royal Billing.lnk" (
  del "%STARTUP%\Royal Billing.lnk"
  echo Done. Royal Billing will no longer open automatically at login.
) else (
  echo Auto-start was already off - nothing to change.
)
echo Your bills and data are not affected.
pause
