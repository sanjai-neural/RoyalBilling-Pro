@echo off
rem Makes Royal Billing open automatically every time you log in to this PC.
rem Run this ONCE from inside the Royal Billing folder.
rem To turn it off again, run "Disable Auto-Start (Windows).bat".
setlocal
set "HERE=%~dp0"
set "LAUNCH=%HERE%Start Billing Quietly.vbs"
set "ICON=%HERE%RoyalBilling.ico"
set "VBS=%TEMP%\rb_autostart.vbs"

if not exist "%LAUNCH%" (
  echo Could not find "Start Billing Quietly.vbs" next to this file.
  echo Make sure this file is still inside the Royal Billing folder, then try again.
  pause
  exit /b 1
)
if not exist "%ICON%" set "ICON=%HERE%BillingServer-Windows.exe"

> "%VBS%" echo Set oWS = WScript.CreateObject("WScript.Shell")
>>"%VBS%" echo sLinkFile = oWS.SpecialFolders("Startup") ^& "\Royal Billing.lnk"
>>"%VBS%" echo Set oLink = oWS.CreateShortcut(sLinkFile)
>>"%VBS%" echo oLink.TargetPath = oWS.ExpandEnvironmentStrings("%%SystemRoot%%") ^& "\System32\wscript.exe"
>>"%VBS%" echo oLink.Arguments = """%LAUNCH%"""
>>"%VBS%" echo oLink.WorkingDirectory = "%HERE%"
>>"%VBS%" echo oLink.IconLocation = "%ICON%, 0"
>>"%VBS%" echo oLink.Description = "Royal Billing - starts automatically at login"
>>"%VBS%" echo oLink.Save

cscript //nologo "%VBS%"
set "RC=%ERRORLEVEL%"
del "%VBS%" >nul 2>&1

echo.
if not "%RC%"=="0" (
  echo Sorry, auto-start could not be turned on. Error code %RC%.
) else (
  echo Done! Royal Billing will now open automatically when you log in to this PC.
  echo To turn this off, run "Disable Auto-Start (Windows).bat".
)
pause
