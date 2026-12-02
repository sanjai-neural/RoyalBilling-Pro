@echo off
rem Starts the shared local Billing Server, which then opens the billing
rem software in its own window. Keep the "Billing Server" console window
rem open while you work - closing it stops the server (and the app).
cd /d "%~dp0"
start "Billing Server - keep this window open" BillingServer-Windows.exe
