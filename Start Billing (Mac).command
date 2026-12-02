#!/bin/bash
# Starts the shared local Billing Server on this Mac, for testing.
# First run: right-click this file -> Open, to get past Gatekeeper once.
cd "$(dirname "$0")"
chmod +x ./BillingServer-Mac 2>/dev/null
./BillingServer-Mac
