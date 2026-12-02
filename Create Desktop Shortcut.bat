@echo off
rem Run this ONCE from inside the Royal Billing folder. It creates a real
rem Windows shortcut on your Desktop called "Royal Billing" that starts the
rem app directly - you won't need to open this folder again afterwards.
rem The shortcut uses the quiet launcher: the server window stays minimised
rem on the taskbar, and a second copy is never started by mistake.
setlocal
set "HERE=%~dp0"
set "LAUNCH=%HERE%Start Billing Quietly.vbs"
set "OLD=%HERE%Start Billing.bat"
set "ICON=%HERE%RoyalBilling.ico"
set "VBS=%TEMP%\rb_mkshortcut.vbs"

if not exist "%LAUNCH%" if not exist "%OLD%" (
  echo Could not find the Royal Billing launcher next to this file.
  echo Make sure this file is still inside the Royal Billing folder, then try again.
  pause
  exit /b 1
)
if not exist "%ICON%" set "ICON=%HERE%BillingServer-Windows.exe"

> "%VBS%" echo Set oWS = WScript.CreateObject("WScript.Shell")
>>"%VBS%" echo sLinkFile = oWS.SpecialFolders("Desktop") ^& "\Royal Billing.lnk"
>>"%VBS%" echo Set oLink = oWS.CreateShortcut(sLinkFile)
if exist "%LAUNCH%" (
  >>"%VBS%" echo oLink.TargetPath = oWS.ExpandEnvironmentStrings("%%SystemRoot%%"^) ^& "\System32\wscript.exe"
  >>"%VBS%" echo oLink.Arguments = """%LAUNCH%"""
) else (
  >>"%VBS%" echo oLink.TargetPath = "%OLD%"
)
>>"%VBS%" echo oLink.WorkingDirectory = "%HERE%"
>>"%VBS%" echo oLink.IconLocation = "%ICON%, 0"
>>"%VBS%" echo oLink.Description = "Royal Billing - offline billing software"
>>"%VBS%" echo oLink.Save

cscript //nologo "%VBS%"
del "%VBS%" >nul 2>&1

echo.
echo Done! A "Royal Billing" shortcut is now on your Desktop.
echo Double-click it any time to start the billing software.
pause
