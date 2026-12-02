# Royal Billing — Pro

**The world's lightest offline billing software.** One HTML file, zero installs, zero dependencies, zero internet connection required. Works on Mac and Windows.

![Royal Billing](icon.png)

## Why it's different

Most billing/invoicing software is a 200MB Electron app that phones home, needs a subscription, and still takes 10 seconds to open. Royal Billing is a single `billing.html` file — under 70 KB — that runs in any browser, instantly, completely offline. Your data never leaves your computer.

- **Truly lightweight** — the entire app is one HTML file. No npm, no Electron, no runtime to install.
- **100% offline** — no account, no internet connection, no telemetry. Your invoices stay on your machine.
- **Cross-platform** — the same app runs identically on macOS and Windows, with a native-feeling launcher on each.
- **One-click launch, no Terminal** — a proper `.app` bundle on Mac, a silent background launcher on Windows. Double-click and go.
- **Shared data across browsers** — an optional tiny local server (a single compiled binary, no setup) keeps every browser on the PC in sync through one `data.json` file.
- **Full GST / tax engine** — CGST + SGST or IGST for Indian businesses, or switch tax off entirely for simple, tax-free invoicing anywhere else in the world.
- **Any currency** — type any currency symbol and every total, report and printed bill updates, amount-in-words included.
- **Dark mode**, a clean modern UI, and a fully responsive print layout for A4, A5 and thermal POS receipts (58mm / 80mm / custom width).

## Features

- **Billing** — fast item entry, auto product-price lookup, phone-number customer autofill, discounts (% or flat), configurable tax, instant PDF download or direct print.
- **History** — search and filter every past bill by number, customer, phone, product or payment mode; export everything to CSV.
- **Reports** — sales dashboard with day/week/month/year ranges, a sales chart, top products, payment-mode breakdown and top customers.
- **Customers** — full CRUD customer directory with per-customer bill history and lifetime spend.
- **Products** — a reusable price list that auto-fills while billing.
- **Backups** — automatic backup on every save (when run with the bundled server), plus one-click manual export/restore, and a guarded "erase all data" option that always makes a safety backup first.
- **Settings** — shop details, invoice numbering, tax rules, 24-hour clock toggle, currency, accent colour, logo, and paper/receipt size — all without touching a config file.

## Quick start

### macOS
1. Download/clone this folder.
2. Double-click **`Royal Billing.app`**.
3. The app opens in your default browser. That's it — no Terminal, no install.

### Windows
1. Download/clone this folder.
2. Double-click **`Start Billing.bat`** (or **`Start Billing Quietly.vbs`** for a silent background launch).
3. Optional: run **`Enable Auto-Start (Windows).bat`** to have it launch automatically at sign-in.

### No server, just the file
You can also open `billing.html` directly in any browser with no launcher at all. Every feature works — the only difference is that data is saved per-browser instead of being shared across browsers on the same PC. Start fresh by opening Settings and clearing the sample data, or keep it as a working example.

## How it works

- **`billing.html`** — the entire application: UI, styling and logic in one file. No build step, no dependencies.
- **`BillingServer-Mac` / `BillingServer-Windows.exe`** — a tiny, pre-compiled local HTTP server that lets every browser on the same PC read and write one shared `data.json` file. This is optional; the app works perfectly without it, just without cross-browser sync. These are **compiled binaries only** — their source isn't part of this repo.
- **`data.json`** — your data: shop settings, invoices, products and customers, as one plain JSON file you can back up, inspect or move anywhere.
- **`Royal Billing.app`** / the `.bat` / `.vbs` launchers — convenience launchers that start the server (if present), find the right browser, and reopen your existing window instead of opening duplicates.

This repository ships with sample demo data (a fictional shop, fictional customers) purely so screenshots and a first run look good — open Settings to replace it with your own shop details in under a minute.

## Tech

Vanilla HTML/CSS/JS — no frameworks, no bundler, no package manager. The local sync server is a small Go program distributed as pre-built binaries for Mac and Windows.

## License

MIT — see [LICENSE](LICENSE). Use it, fork it, ship it.
