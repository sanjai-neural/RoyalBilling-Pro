<p align="center">
  <img src="icon.png" alt="Royal Billing" width="96">
</p>

<h1 align="center">Royal Billing Pro</h1>

<h3 align="center">The world's lightest billing software</h3>

<p align="center">
  Offline billing and invoicing software, in one 74 KB HTML file.<br>
  No installation, no account, no internet connection, no subscription. Runs on macOS and Windows.
</p>

<p align="center">
  <img alt="App size: 74 KB" src="https://img.shields.io/badge/app%20size-74%20KB-1e6f50">
  <img alt="Dependencies: 0" src="https://img.shields.io/badge/dependencies-0-1e6f50">
  <img alt="Works offline" src="https://img.shields.io/badge/works-offline-1e6f50">
  <img alt="Platforms: macOS and Windows" src="https://img.shields.io/badge/platform-macOS%20%7C%20Windows-211f1a">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-211f1a"></a>
</p>

<p align="center">
  <a href="#installation">Install</a> &nbsp;|&nbsp;
  <a href="#user-manual">User manual</a> &nbsp;|&nbsp;
  <a href="#terms-of-use">Terms of use</a>
</p>

---

## Contents

1. [Overview](#overview)
2. [Features](#features)
3. [Tech stack](#tech-stack)
4. [How it works](#how-it-works)
5. [Folder structure](#folder-structure)
6. [Data model](#data-model)
7. [Installation](#installation)
8. [User manual](#user-manual)
9. [Keyboard shortcuts](#keyboard-shortcuts)
10. [Troubleshooting](#troubleshooting)
11. [FAQ](#faq)
12. [Privacy and security](#privacy-and-security)
13. [Development](#development)
14. [Terms of use](#terms-of-use)
15. [License](#license)

---

## Overview

Royal Billing is a billing and invoicing application for shops, small businesses and freelancers. The entire application (interface, styling and logic) is one file, `billing.html`, about 70 KB in size. It opens in any modern browser and works without an internet connection.

An optional companion program, the **Billing Server**, is a small local server that stores all data in one `data.json` file on the computer. With it running, every browser on that computer shares the same bills, and an automatic backup is written on every change. Without it, the app still works fully and stores data inside the browser.

**Who it is for**

- Shop counters that need fast billing and printed receipts (A4, A5 or thermal POS).
- Businesses in any country: tax names, rates and currency are all configurable.
- Anyone who wants their billing data to stay on their own computer.

---

## Features

### Billing
- Fast item entry with keyboard navigation (Enter moves Product → Qty → Price → next row).
- Product name autocomplete with automatic price fill from your product list.
- Customer lookup by phone number from your customer list and past bills.
- Discount as a percentage or a flat amount, applied before tax.
- Configurable tax: dual tax (for example CGST + SGST), single tax (for example VAT, Sales Tax, IGST) or no tax.
- Six payment modes: Cash, UPI, Card, Bank Transfer, Cheque, Credit (Pending).
- Grand total rounded to the nearest whole unit, with the round-off shown on the bill.
- Amount in words printed on every bill, in the currency you choose.
- Live print preview beside the form.
- Save, Save & Print, or Download PDF (through the browser's "Save as PDF").

### Printing
- **A4** full page, **A5** half page, or **POS thermal receipt** (80 mm, 58 mm, or a custom width).
- Your shop name, tagline, address, phone, email, Tax ID, logo, UPI ID, terms and a thank-you line on every bill.
- Choose the accent colour used on printed bills.
- The printed bill is always black on white, whatever theme the app is using.
- Optional **Direct Print** mode on Windows: Save & Print goes straight to the default printer with no dialog.

### History
- Every saved bill, searchable by bill number, customer, phone or product.
- Filter by date and payment mode.
- Open, re-download, re-print or delete any bill.
- Export all bills to CSV (opens in Excel, Numbers or Google Sheets).

### Reports
- Ranges: Today, Yesterday, This week, This month, Last month, This year, or a custom date range.
- Total sales, bill count, average bill, items sold, tax collected, discount given and credit pending, with change versus the previous period.
- Sales-by-day chart, top products, payment-mode breakdown and top customers.
- Printable report.

### Customers and products
- Customer directory with each customer's bills, lifetime spend, average bill, pending credit and last bill date.
- Product price list that fills prices automatically while billing.

### Data safety
- Automatic backup on every change when the Billing Server is running.
- One-click manual backup export (`.json`) and restore.
- Guarded "Erase all data" that requires typing `confirm` and keeps your shop settings.

### Interface
- Light theme by default, with an optional dark theme (remembered per browser).
- Responsive layout for laptops and smaller screens.

---

## Tech stack

| Layer | Technology | Notes |
|---|---|---|
| Application | HTML5, CSS3, vanilla JavaScript (ES2020+) | One file, no framework, no build step, no package manager |
| Styling | CSS custom properties | Light and dark themes from one set of design tokens |
| Typography | System fonts only (Georgia, and the platform sans-serif) | No web-font downloads, so it works offline |
| Storage (standalone) | Browser `localStorage` | Key `billing_db_v1` |
| Storage (with server) | `data.json` on disk | Shared by every browser on the computer |
| Local server | Go 1.24, distributed as compiled binaries | Listens on `127.0.0.1` only, on a free port chosen at start-up |
| PDF and printing | Browser print engine with `@media print` CSS | A4, A5 and thermal POS layouts |
| macOS launcher | `.app` bundle running a Bash script | Starts the server silently, no Terminal window |
| Windows launchers | Batch (`.bat`) and VBScript (`.vbs`) | Quiet start, desktop shortcut, auto-start at login |

**Runtime requirements:** any current version of Chrome, Edge, Safari or Firefox. Nothing else needs to be installed.

---

## How it works

```mermaid
flowchart LR
    U[Shop owner] --> L[Launcher<br/>Royal Billing.app / Start Billing]
    L --> S[Billing Server<br/>127.0.0.1 only]
    S -->|serves| H[billing.html<br/>in the browser]
    H -->|GET / POST api/data| S
    S --> D[(data.json)]
    S --> B[(backups/)]
    H -.->|always| LS[(Browser localStorage)]
```

1. The launcher starts the Billing Server, which prints its address to `server-log.txt` and opens `billing.html` in the browser.
2. When the page loads, it asks the server for the current data (`GET api/data`).
3. Every change is saved to the browser's `localStorage` immediately, then sent to the server (`POST api/data`), which writes `data.json` and a timestamped copy into `backups/`.
4. If the server is not reachable (for example, `billing.html` was opened directly), the app keeps working from `localStorage`. The badge in the top-right corner shows which mode you are in: **Shared data** or **This browser only**.

The launchers also prevent a second copy of the server from starting: clicking the launcher again only brings the existing billing window back.

---

## Folder structure

```
RoyalBilling-Pro/
├── billing.html                          The whole application (UI, styles, logic)
├── data.json                             Your data, written by the Billing Server (ships with demo data)
├── backups/                              Automatic backups, one file per change (ignored by git)
├── server-log.txt                        Server address and start-up log (ignored by git)
│
├── BillingServer-Mac                     Local server for macOS (compiled binary)
├── BillingServer-Windows.exe             Local server for Windows (compiled binary)
│
├── Royal Billing.app/                    macOS launcher: double-click to start
│   └── Contents/
│       ├── Info.plist
│       ├── MacOS/RoyalBilling            Launcher script
│       └── Resources/AppIcon.icns
├── Start Billing (Mac).command           macOS: start the server from Terminal (for testing)
├── Create Desktop Shortcut (Mac).command macOS: put a launcher on the Desktop
│
├── Start Billing.bat                     Windows: start with a visible server window
├── Start Billing Quietly.vbs             Windows: start with the server minimised (recommended)
├── Start Billing (Direct Print).bat      Windows: print straight to the default printer, no dialog
├── Start Billing (No Server - Backup).bat Windows: open without the server if SmartScreen blocks it
├── Create Desktop Shortcut.bat           Windows: create a "Royal Billing" Desktop shortcut
├── Enable Auto-Start (Windows).bat       Windows: open Royal Billing at every login
├── Disable Auto-Start (Windows).bat      Windows: turn auto-start off
│
├── RoyalBilling.ico                      Windows icon
├── icon.png                              App icon
├── LICENSE                               MIT License
├── README.md                             This file
└── .gitignore
```

---

## Data model

All data is one JSON object, stored in `data.json` (with the server) or in `localStorage` under `billing_db_v1` (without it).

```jsonc
{
  "settings": {
    "name": "My Shop",              // shop name on the bill
    "tag": "", "addr": "", "phone": "", "email": "",
    "gstin": "",                    // Tax ID (GSTIN, VAT number, etc.)
    "prefix": "INV", "start": 1,    // invoice numbering: INV/2026/00001
    "currency": "₹",
    "gstOn": false,                 // tax ON / OFF
    "taxType": "none",              // "cgst" = dual, "igst" = single, "none"
    "taxRate": 0,
    "taxLabel1": "CGST", "taxLabel2": "SGST", "taxLabelSingle": "IGST",
    "cgstMode": "optional", "sgstMode": "optional",
    "paper": "a4",                  // "a4" | "a5" | "pos"
    "posW": "80",                   // "80" | "58" | "custom"
    "showTime": true,
    "upi": "", "terms": "", "thanks": "",
    "accent": "#…", "logo": ""      // logo is stored as an image data URL
  },
  "invoices":  [ /* saved bills: number, date, customer, phone, address, mode, items, discount, tax */ ],
  "products":  [ /* name and price */ ],
  "customers": [ /* name, phone, address */ ],
  "lastBackup": "…"
}
```

Because it is plain JSON, you can open it in any text editor, keep copies anywhere, or import it into other tools.

---

## Installation

### macOS

1. Download the repository (green **Code** button, then **Download ZIP**) and unzip it, or clone it:
   ```bash
   git clone https://github.com/sanjai-neural/bilingsystem.git
   ```
2. Double-click **Royal Billing.app**.
3. The first time only, macOS may say the app is from an unidentified developer. Right-click the app, choose **Open**, then **Open** again.
4. The billing window opens in your browser.

You can drag **Royal Billing.app** to the Dock or Applications folder. The first time it runs from somewhere else, it asks you to pick the Royal Billing folder once, then remembers it.

### Windows

1. Download and unzip the repository.
2. Double-click **Create Desktop Shortcut.bat** once. A **Royal Billing** shortcut appears on the Desktop.
3. Double-click the shortcut to start billing.
4. Optional: run **Enable Auto-Start (Windows).bat** to open Royal Billing every time you log in.

If Windows SmartScreen shows "Windows protected your PC", click **More info**, then **Run anyway**. If you cannot allow it, use **Start Billing (No Server - Backup).bat**, which opens the app without the server (data is then kept per browser).

### Without the server (any computer)

Open `billing.html` directly in a browser. Everything works; the only difference is that data is stored in that browser only, and automatic backups to `backups/` are not written.

---

## User manual

### 1. First-time setup

1. Open the **Settings** tab.
2. Under **Business details**, enter your shop name, tagline, address, phone, email and (optionally) a logo.
3. Under **Invoicing**, set the invoice prefix, the starting invoice number, your currency symbol (default `₹`) and your Tax ID if you have one.
4. Under **Tax settings**, set up tax (see section 2).
5. Under **Receipt & appearance**, choose the print format (A4, A5 or POS receipt), whether to show the time on bills, the accent colour, a UPI ID, your terms and conditions and a thank-you line.

Settings save automatically as you type. The repository ships with a fictional demo shop and sample bills so the app looks complete on first run. Replace the shop details in Settings, and use **Erase all data** (section 9) to clear the sample bills when you are ready.

### 2. Setting up tax for your country

Royal Billing does not assume any country's tax system. You choose the structure and the names.

1. In **Settings → Tax settings**, set **Tax on bills** to **ON**.
2. Choose a **Tax mode**:
   - **Dual tax**: the rate is split equally into two components (for example 18% becomes 9% + 9%).
   - **Single tax**: one component at the full rate.
   - **No tax**: tax-free bills.
3. Enter the default **tax rate %**.
4. Rename the components to match your country. Examples:

| Country or region | Mode | Names |
|---|---|---|
| India (within a state) | Dual | CGST + SGST |
| India (between states) | Single | IGST |
| UK, EU | Single | VAT |
| United States | Single | Sales Tax |
| Canada (some provinces) | Dual | GST + PST |
| Australia, New Zealand | Single | GST |

The names you enter appear everywhere: the bill form, the printed bill and the CSV export. For dual tax, each component can be set to **Optional – choose per bill** (a checkbox appears on each bill) or **Off – never show this**.

If tax is **OFF**, tax fields are hidden everywhere and bills are simple, tax-free invoices.

> Royal Billing calculates what you configure. It does not know your local tax law. Check the rates and rules that apply to your business with a qualified accountant.

### 3. Creating a bill

1. Open **New Bill**. The invoice number, date and time fill in automatically.
2. Type the customer's **phone number**. If they are already in your customers or past bills, their name and address fill in (or click the hint to use them). Leave the name blank for a walk-in customer.
3. Choose the **payment mode**. Use **Credit (Pending)** for bills to be paid later; they appear as pending credit in Reports and in the customer's record.
4. Add items. Type a product name (suggestions come from your product list), press **Enter** to move to Qty, **Enter** to Price, and **Enter** again to start a new row. **+ Add item** also adds a row; **×** removes one.
5. Under **Discount & tax**, enter a discount (percentage or flat amount) and pick the tax type and rate for this bill.
6. Check the preview on the right, then:
   - **Save** stores the bill.
   - **Save & Print** stores it and opens the print dialog.
   - **Download PDF** opens the print dialog; choose **Save as PDF** (or **Microsoft Print to PDF** on Windows) as the printer.
   - **New** clears the form for the next bill.
   - **Sample** fills in example items, useful for testing your print layout.

How the total is calculated:

```
Subtotal      = sum of (quantity × price)
Discount      = percentage of subtotal, or flat amount (never more than the subtotal)
Taxable value = Subtotal − Discount
Tax           = Taxable value × rate   (split in half for each dual-tax component)
Grand total   = Taxable value + Tax, rounded to the nearest whole unit (round-off shown)
```

### 4. Printing

- **A4 / A5**: set your printer's paper size to match, and turn off browser headers and footers in the print dialog for a clean page.
- **POS receipt**: choose **POS receipt** in Settings and pick 80 mm, 58 mm or a custom roll width. In the print dialog, select your thermal printer and set margins to **None**.
- **Direct Print (Windows)**: set your receipt or A4 printer as the Windows default printer, then start with **Start Billing (Direct Print).bat**. Save & Print will print immediately without a dialog.

### 5. History

Open **History** to see every saved bill, newest first. Use the search box (bill number, customer, phone or product), the date picker and the payment-mode filter to narrow the list. Each row has **Open** (load into New Bill), **Download**, **Print** and **Delete**. **Export CSV** downloads every saved bill, oldest first, with one column per tax component.

### 6. Reports

Open **Reports** and choose a range at the top, or **Custom** to pick dates. You get totals, a sales-by-day chart, top products, payment modes and top customers. **Print report** prints the current view.

### 7. Customers

Open **Customers** to search, add (**+ New customer**), view or delete customers. **View** shows that customer's details, bill history, total spent, average bill, pending credit and last bill date. Customers are also suggested automatically when you type a phone number on a new bill.

### 8. Products

Open **Products** to keep a price list. Type a name and price and press **Enter** to add. While billing, choosing a product fills its price automatically. You can still change the price on any individual bill.

### 9. Backup, restore and erase

In **Settings → Backup**:

- **Automatic backup** (with the Billing Server): every change writes a timestamped copy to the `backups/` folder, named like `data-20261203-093948.json`.
- **Export backup (.json)**: downloads a full copy of your data. Do this weekly and keep a copy on a USB drive or cloud storage, in case the computer fails. The top-right **Backup due** badge reminds you.
- **Restore backup…**: pick a backup file to load it. Your current data is replaced; before that happens, a safety copy of it is downloaded as `before-restore-<date>.json`.
- **Danger zone → Erase all data**: deletes all bills, products and customers (and the shared data file, when the server is running). Shop settings are kept. You must type `confirm` to enable the button, and a safety backup is made first.

### 10. Moving to a new computer

1. On the old computer, **Export backup (.json)** from Settings.
2. Copy the Royal Billing folder (or download it again) to the new computer.
3. Start Royal Billing, go to **Settings → Restore backup…**, and choose the exported file.

### 11. Light and dark theme

Click the moon or sun button in the top-right corner. The choice is remembered in that browser. Printed bills are unaffected.

---

## Keyboard shortcuts

| Shortcut | Action |
|---|---|
| `Ctrl` + `S` / `⌘` + `S` | Save the current bill |
| `Ctrl` + `P` / `⌘` + `P` | Save & Print |
| `Enter` in an item row | Move to the next field; on Price, start a new row |
| `Enter` in Products | Move from name to price, then add the product |

---

## Troubleshooting

| Problem | Fix |
|---|---|
| Badge shows **This browser only** | The Billing Server is not running. Start the app with the launcher instead of opening `billing.html` directly. |
| macOS says the app "cannot be opened" | Right-click **Royal Billing.app**, choose **Open**, then **Open**. This is only needed once. |
| Windows SmartScreen blocks the server | Click **More info**, then **Run anyway**, or use **Start Billing (No Server - Backup).bat**. |
| Clicking the launcher does nothing | Royal Billing is already running. The launcher brings the existing window forward; check the taskbar or Dock. |
| The server will not start | Open `server-log.txt` in the Royal Billing folder for the error. |
| Bills look different in two browsers | One of them is in "This browser only" mode. Open both through the launcher so they share `data.json`. |
| Printed bill has a URL and date at the edges | Turn off **Headers and footers** in the print dialog. |
| POS receipt is cut off or too small | Check the roll width in Settings and set the print margins to **None**. |
| "Storage full" message | The browser's storage limit was reached (usually by a large logo). Export a backup now, then use a smaller logo image. |

---

## FAQ

**Does it need the internet?**
No. Nothing is downloaded or uploaded. It works on a computer that has never been online.

**Where is my data?**
In `data.json` inside the Royal Billing folder when the server is running, and in the browser's storage in every case.

**Can several computers share one set of bills?**
Not in this version. The server only accepts connections from the same computer (`127.0.0.1`). Each computer keeps its own data; use backup export and restore to move data between them.

**Can I use any currency?**
Yes. Type any symbol in Settings. Common symbols (₹, $, €, £, ¥ and many more) also get the currency name in the amount in words. Numbers in words use the Indian grouping (Thousand, Lakh, Crore).

**Can I change the invoice number format?**
You can set the prefix and the starting number. Bills are numbered `PREFIX/YEAR/00001`, and numbering continues from the highest number used in that year.

**Is there a mobile app?**
No. It runs in a desktop browser. It may open on a tablet browser, but it is designed and tested for laptops and desktops.

---

## Privacy and security

- **No network calls.** The app does not contact any server other than the local Billing Server on the same computer.
- **No accounts, tracking, analytics or telemetry.**
- **Local only.** The Billing Server listens on `127.0.0.1`, so other devices on your network cannot reach it.
- **Your responsibility.** Anyone with access to the computer can open the app and read the data; there is no password or encryption. Protect the computer with your operating system's user account and disk encryption if your data is sensitive, and keep backups.

---

## Development

There is nothing to install or build.

```bash
git clone https://github.com/sanjai-neural/bilingsystem.git
cd bilingsystem
open billing.html          # macOS
start billing.html         # Windows
```

To work with the shared-data mode, run the server for your platform from the folder (`./BillingServer-Mac` or `BillingServer-Windows.exe`) and open the address it prints.

**Code layout inside `billing.html`**

- `<style>`: design tokens (`:root` and `[data-theme="dark"]`), app styles, then the printed-bill styles and `@media print` rules.
- `<body>`: the six views (`#v-new`, `#v-hist`, `#v-rep`, `#v-cust`, `#v-prod`, `#v-set`).
- `<script>`: storage and server sync, calculation (`calc`), bill templates (`sheet`, `sheetPos`, `totRows`), and one render function per view.

**Conventions**

- Form fields are bound by attribute: `data-f` (bill fields), `data-s` (settings), `data-k` (item-row fields). Keep these names stable; saved data depends on them.
- Keep the app to one file with no external requests, so it continues to work offline.
- The printed bill must stay readable in black and white and must not depend on the app theme.

The Billing Server binaries are distributed pre-built. Their source code is not included in this repository.

**Contributing**

Issues and pull requests are welcome. Please describe the change, test it in at least one browser on macOS or Windows, and check printing for A4 and POS layouts if you touch the bill templates.

---

## Terms of use

These terms describe how Royal Billing is provided. They supplement, and do not restrict, the rights you have under the [MIT License](LICENSE). If anything here conflicts with the License, the License applies.

1. **Provided as is.** Royal Billing is provided "as is", without warranty of any kind, express or implied, including fitness for a particular purpose. The authors are not liable for any loss or damage arising from its use, including lost data, lost revenue, incorrect bills or business interruption.

2. **Tax and legal compliance is yours.** The software calculates tax using the rates, names and rules you configure. It is not tax, accounting or legal advice, and it is not certified as compliant with any country's invoicing, e-invoicing or tax-filing requirements (for example GST e-invoicing in India or VAT digital-record rules in the UK or EU). You are responsible for checking that your bills meet the laws that apply to your business.

3. **Your data is your responsibility.** All data is stored on your own computer. The authors never receive, store or have access to it and cannot recover it. Export backups regularly and keep copies on a separate device.

4. **Check your bills.** Review totals, tax and customer details before giving a bill to a customer or filing records. Report any calculation error you find as an issue so it can be fixed.

5. **Compiled server binaries.** `BillingServer-Mac` and `BillingServer-Windows.exe` are provided as compiled programs for convenience. Their source code is not included. You may choose not to use them; the application works without them, with data kept in the browser.

6. **Demo data.** The sample shop, customers and bills included in `data.json` are fictional and exist only for demonstration. Any resemblance to real businesses or people is coincidental.

7. **Third-party software.** Royal Billing runs inside your web browser and operating system, which are governed by their own terms. Printing and PDF output depend on your browser, printer and drivers.

8. **Trademarks.** Product and company names mentioned in this document (for example Windows, macOS, Chrome, Edge, Safari, Excel) belong to their respective owners and are used only to describe compatibility.

9. **Changes.** These terms may be updated in future versions of this repository. The version included with the copy you are using applies to that copy.

By using Royal Billing, you accept these terms.

---

## License

Released under the [MIT License](LICENSE).

Copyright © 2026 Sanjai S
