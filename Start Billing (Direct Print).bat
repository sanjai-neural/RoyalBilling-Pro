@echo off
rem Same as "Start Billing.bat", but "Save & Print" sends straight to the
rem DEFAULT printer with no print dialog. Set your receipt/A4 printer as the
rem Windows default printer first.
cd /d "%~dp0"
set BILLING_KIOSK=1
start "Billing Server - keep this window open" BillingServer-Windows.exe
