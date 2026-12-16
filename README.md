# FabricBOM

**Cross-product Bill of Materials generator for Fortinet Security Fabric deployments**

![Version](https://img.shields.io/badge/version-1.0.1b-blue) ![License](https://img.shields.io/badge/license-MIT-green) ![PWA](https://img.shields.io/badge/PWA-installable-purple) ![Offline](https://img.shields.io/badge/offline-ready-brightgreen)

![FabricBOM demo BOM screenshot](docs/screenshots/fabricbom-screenshot-demobom.jpg)

---

## Overview

FabricBOM is a client-side web application for building and exporting structured Bill of Materials quotes for Fortinet network security deployments. Select from 30+ supported products across eight solution categories, configure hardware models, support tiers, and add-on licenses, then assemble everything into a single exportable BOM — no backend, no installation, no internet connection required.

Designed to be run entirely offline. Install it as a web app on most modern browsers, iOS, or Android for convenient repeat access.

> **Disclaimer:** FabricBOM is not an officially sanctioned Fortinet product. Always validate output against official Fortinet product ordering guides. All source and reference materials are public.

---

## Features

### Building a BOM
- **30+ product configurators** — dedicated per-product pages organized in a sidebar by solution category
- **Per-product configuration** — select hardware model, quantity, FortiCare support tier, and product-specific add-on licenses
- **Sections** — **Add ▸ Add section** inserts a divider for a site, phase, or option (e.g., "Core Firewall", "Option A – SD-WAN") with an optional note and price total; everything below a section belongs to it until the next one
- **Item classification** — tag line items as REQUIRED, OPTIONAL, or EXCLUDED; items without pricing auto-flag as ATTENTION
- **Inline editing** — edit quantities, notes, product and section names, and item types directly in the BOM table
- **Drag-to-reorder** — drag products, sections (with everything under them), and individual line items into any order; line items can also be moved with ↑/↓ from the keyboard
- **Copy & paste** — duplicate a product, or a section with everything under it, anywhere in the BOM; the clipboard persists across reloads and other open tabs, so blocks can be moved between projects
- **Add part numbers** — with a price list loaded, **Add ▸ Add part numbers** opens on a search of it: part numbers and descriptions, `OR` / `NOT` / `"phrases"`, family and type filters, and one result per part number (term versions -12 / -36 / -60 collapse to -DD; a part number the price list sells in one term only, such as some -12-only services, keeps its own suffix) showing every term's price side by side, with the project's term highlighted. Tap **+ Add**, and again for more. **Paste a list** takes part numbers from an email or spreadsheet, one per line with an optional quantity: matches are filled in from the price list, repeats are merged, and anything not in it is listed with **Add anyway**. Picks land in **Your list** one line each — quantity, type, and **More** for the description, notes and term — under an optional heading for the BOM; anything else can be entered manually, with sub-headings to organize the lines, and **Add N to BOM** puts the list in
- **Configure a product** — **Add ▸ Configure a product…** opens the product list (behind ☰ on a phone) to build a FortiGate, FortiSwitch, FortiAP and more step by step

### Project Management
- **New BOM** — one click in the sidebar clears the BOM and Project Information to start a fresh quote (with a confirmation when there's anything to lose)
- **Named project saves** — the toolbar **Save** button stores the project under its Customer / Opportunity name (asking for one if it's blank) and shows **Saved** or an unsaved-changes dot, so it's always clear whether the current BOM has been saved
- **Version history** — each project retains previous saves; restore any prior version with one click
- **Session persistence** — IndexedDB keeps your active BOM intact across page refreshes
- **Project metadata** — capture customer/opportunity name, opportunity ID, SE name, date, and project scope notes

### Pricing
- **Price list upload** — drag-and-drop a Fortinet CSV or XLSX price list to apply pricing across all BOM items; columns are matched by name, so old and new Fortinet layouts both import even as columns are added, dropped, or reordered
- **Several price lists, newest in use** — upload more than one price list (several files at once is fine) and FabricBOM keeps them all, always using the newest by effective date for the BOM, Search price list and Pricing & Quotes. Earlier lists keep part number, price and description, so they take little space; each can be deleted in **Settings ▸ Pricing**. Uploading the same list again replaces it, and a list that looks like a different region or currency asks before mixing the two
- **What changed** — after a newer list is added, the bell and **Settings ▸ Pricing** offer *What changed since …*: part numbers whose price went up or down (largest change first), new ones, and removed ones, each searchable and opening its card
- **BOM price history** — click the **Project total** (nothing shows on the BOM until you do) for a chart of the BOM's list price in each list, compared like for like (only part numbers priced in every list count, so new models don't look like price rises), with the biggest changes in dollars and the part numbers left out
- **Removed part numbers** — a BOM line the newest list no longer has says which price list dropped it and its last price there
- **Auto-applied pricing** — matched prices appear inline; SKUs with no price match are flagged automatically
- **Price list check** — every time the BOM is shown, or a part number or the term changes, each line is checked against the price list: subscriptions follow the project term only to a term the price list actually has (a part number sold as -12 only stays -12; one without the chosen term uses the nearest term it does have and says so), and descriptions come from the price list. Your own text is kept, so turning off **Settings ▸ Currency & Pricing ▸ Use price list descriptions** brings it back
- **Notifications** — the bell in the top bar lights up when something needs attention: no price list yet (with an **Upload price list** button, opened once on a first visit), part numbers the price list doesn't have (**Show it** jumps to the first one), a price list that took effect over 90 days ago (**Upload a newer one**, or **Remind me next week**), or what changed in a newly added price list. A link pinned to the bottom of the panel (currently *Take a tour of the Security Fabric*) lights the bell with a dot until it's dismissed; the link itself stays
- **Upload from anywhere** — without a price list, the welcome screen and an empty BOM show an **Upload price list** box (drop a file on it or tap the button), and the BOM's footer has an upload link
- **Section totals** — optionally show a price total on each section
- **Pricing & Quotes** — pick a BOM (the current one is already picked), a section, and a partner type, and the quote updates straight away: lines grouped like the BOM with list price, discount and net price, plus product and section subtotals and a totals bar with the list total, discount ($ and %) and net. Type a discount on any line to override the partner rate (↺ puts it back); on phones, tap a line. Notes above the quote say when a partner type has no rate for a category the BOM uses, or a part number isn't in the price list. **Export to SFDC** downloads the Salesforce CPQ CSV for AMER, EMEA or APAC
- **Quote scope** — quote the entire BOM or just one section, so a multi-phase BOM can be priced and exported per phase / site
- **Discount rate matrix** — a discount % per price list category for each partner type, folded away below the quote. Picking a partner type that has no rates explains this and offers to import the CSV or enter the rates. Import or export `partner_rate_matrix.csv`, or add, rename, re-type and remove extra partner-type and named-account columns there; rates carry over on rename. On phones the rates show one partner type at a time

### Export & Sharing
- **Export ▸ Excel (.xlsx)** — project details plus a filterable line-item table (section, heading, sub-heading, part number, description, qty, type, notes), with list price, extended price, and totals when a price list is loaded; built with the bundled SheetJS library, so it works offline. The workbook also carries a hidden **FabricBOM data** sheet (the same project data a share link holds) so it can be reopened in FabricBOM
- **Export ▸ CSV (.csv)** — the same line-item table as a plain CSV for importing into other tools
- **Export ▸ Print / Save as PDF** — browser-native print layout optimized for customer-ready output
- **Export ▸ Copy share link** — a compressed URL containing the full BOM; pastes as a named hyperlink in email / Teams / Slack and as a plain URL elsewhere, and recipients open it directly in their browser
- **Export ▸ Copy to clipboard** — the line items as a table for Excel, CSV, or Markdown
- **File ▸ Download .fbom file** — the native FabricBOM format for saving a full project to disk
- **File ▸ Open file** — reopens a `.fbom`, Excel, or CSV file:
  - an **Excel** export that hasn't been changed reopens exactly, including section notes, type overrides, and password protection
  - an **edited Excel** export keeps your edits — changed quantities, added or removed rows, retyped items, and updated project details — while the hidden sheet fills in what a table can't hold
  - a **CSV** export (or any spreadsheet with a *Part Number* / *SKU* column) is read row by row and replaces the BOM's line items, keeping the current Project Information since CSV files don't include it
  - SKUs exported with a -12 / -36 / -60 term are turned back into -DD so the term selector keeps working
- Term suffixes (-12 / -36 / -60) are resolved on every SKU in every export
- **Global license term** — apply 1-year, 3-year, 5-year, or co-term suffixes to all SKUs. With a price list loaded, a part number only ever moves to a term the price list has: one sold in a single term (such as -12 only) keeps it, and one without the chosen term uses the nearest available term. A row set to keep its own term (As-Is) says so under its description, with a link to switch it to the project term; that choice is saved in share links, backups and exported files

### Security & Privacy
- **Read-Only mode** — lock a BOM against accidental edits; toggle with a single checkbox
- **Password protection** — optionally require a password to unlock; encrypts the Customer, Opportunity ID, and Project Scope fields in all exports so recipients without the password cannot view sensitive deal details
- **Fully local** — all data (projects, pricing, BOM state) is stored in your browser's IndexedDB and never transmitted to any server

### App & Accessibility
- **Progressive Web App** — installable on desktop, iOS, and Android; works fully offline via service worker
- **Sidebar** — New BOM and a search box on top, then **Current BOM** and **Saved BOMs**, then collapsible groups: **Part numbers & pricing** (Add part numbers, Search price list, Pricing & Quotes, and the price list itself, or *Add a price list* when there isn't one), **Products** by solution category, and **Plugins** when any are installed. Settings, Help and About sit in a footer pinned to the bottom. Each group remembers whether it's open
- **Search everything from the sidebar** — one box (press `/` or Ctrl/⌘+K) filters the menu as you type, opening any group with a match, and with a price list loaded lists the matching part numbers with their price at the project's term. **+** adds one; tapping a result opens its card; *See all* opens Search price list with the same query
- **Quick add** — parts added from the sidebar search, a part number card or Search price list go into an *Added from search* block at the very end of the BOM (repeats raise the quantity), and the BOM scrolls to the new line and highlights it — straight away if the BOM is on screen, otherwise when you next open it (the toast has **Show** and **Undo**). A part number sold in several terms is added as -DD so it follows the project term; one picked in a different term on purpose keeps that term
- **Part number card** — everything the price list says about a part number: descriptions, list price by term with the project's term highlighted, every other column under *All details*, and a quantity with **Add to BOM**. With two or more price lists loaded, a small ticker shows the change since the previous list, and *All details* opens a price history chart: one point per price list, a smooth line that never overshoots the real prices, hover or tap a point for its price and the % change from it to today, and a marker where the part number first appeared. Click a part number in the BOM to open its card, with a line saying which product it's in; on phones, tap the line and then **Details**. A bottom sheet on phones
- **Goes with** — a part number's card lists what goes with its model, worked out from the price list alone: the hardware (including region versions such as FAP-431F-A / -E), hardware bundles, subscriptions, and FortiCare & RMA, each with its price at the project's term and a **+** to add it. Open one to move to its card. On a card opened from a BOM line, **+** puts the part number right under that line, in the same product and at the line's quantity (one already in that product gets more instead). Subscription part numbers use model codes that can't be derived from the model name (FG4H1 is the 401G), so the grouping goes by the model named at the start of each description
- **Search price list** — the full price list as a sortable, filterable table; tap a row for its card or **+** to add it
- **Responsive layout** — mobile-optimized with a slide-in sidebar and expandable row details
- **Help & FAQ** — built-in documentation page with animated GIF walkthroughs
- **Dependency-free runtime** — plain HTML, CSS, and JavaScript; no build step, no npm, no frameworks

---

## Supported Products

| Category | Products |
|---|---|
| Network Security | FortiGate (FGT), FortiADC (FAD), FortiDDoS, FortiDeceptor (FDC), FortiPAM, FortiProxy, FortiSandbox (FSA), FortiWeb (FWB) |
| Cloud Security | FortiAppSec Cloud, FortiCNAPP, FortiSASE |
| Email Security | FortiMail (FML), FortiMail Workspace |
| Network Access | FortiAP (FAP), FortiExtender (FEX), FortiPresence, FortiSwitch (FSW) |
| Endpoint Security | FortiClient (FCT), FortiDLP, FortiEDR |
| Access Control | FortiAuthenticator (FAC), FortiNAC |
| Management | FortiAnalyzer (FAZ), FortiAIOps, FortiManager (FMG), FortiMonitor, FortiRecon, FortiSIEM, FortiSOAR |
| Licensing | FortiFlex |
| Part Numbers | Add part numbers (search the price list or type them in) |

---

## Getting Started

**Requirements:** Any modern web browser. No installation, build step, or internet connection needed.

**Open locally:**

```bash
# Option 1 — open directly in your browser
open index.html

# Option 2 — serve with any static file server
npx serve .
python3 -m http.server 8080
```

**Run as a Docker container:**

The repo includes a `Dockerfile`, `compose.yaml` and `nginx.conf` that serve FabricBOM from a small, non-root nginx container on port 8080.

```bash
# Get the code
git clone https://github.com/jmtech-pro/FabricBOM.git
cd FabricBOM

# Option 1 — Docker Compose (recommended)
docker compose up -d --build

# Option 2 — plain Docker
docker build -t fabricbom:latest .
docker run -d --name fabricbom --restart unless-stopped \
  -p 8080:8080 --read-only --tmpfs /tmp \
  --cap-drop ALL --security-opt no-new-privileges:true \
  fabricbom:latest
```

Then browse to `http://<server>:8080`. To use another host port, change the left side of `8080:8080`.

```bash
# Check status and health
docker compose ps
curl http://localhost:8080/healthz

# View logs
docker compose logs -f

# Update to the latest code and redeploy
git pull
docker compose up -d --build

# Stop and remove
docker compose down
```

Notes:

- The browser only enables offline mode and "install as app" over HTTPS (or `localhost`). Over plain HTTP the app still works; put it behind a reverse proxy with a certificate for the full PWA experience.
- All BOM data lives in each browser's IndexedDB and is tied to the site's address. Data saved on another copy of FabricBOM (for example the GitHub Pages site) does not carry over — export a backup there and import it here.

**Basic workflow:**

1. Select a product from the sidebar (use the search box at the top to filter quickly)
2. Configure the hardware model, quantity, support tier, and any add-on licenses
3. Click **Add to BOM**
4. Repeat for each product; use **Add ▸ Add section** to divide the BOM by site, phase, or option, and **Add ▸ Add part numbers** for SKUs you already know
5. Fill in project metadata (customer name, opportunity ID, SE, date, scope)
6. Optionally upload a Fortinet price list to show pricing
7. Click **Save**, then select the license term and use **Export** for Excel, CSV, print/PDF, or a share link

---

## Architecture

FabricBOM is intentionally dependency-free — everything runs in the browser with plain HTML, CSS, and JavaScript.

```
FabricBOM/
├── index.html              # Main hub: sidebar, project metadata, BOM cart
├── sw.js                   # Service worker for offline PWA support
├── manifest.json           # PWA manifest
├── products/               # Self-contained per-product configurators (30+)
│   ├── fortigate-bomgen.html
│   ├── fortiswitch-bomgen.html
│   ├── custom-sku-bomgen.html
│   └── ...
├── docs/
│   ├── help-faq.html       # Built-in help documentation
│   └── screenshots/
├── forti-icons/            # SVG product icons
└── js/
    └── xlsx.mini.min.js    # Bundled SheetJS for Excel export
```

- **`index.html`** hosts the sidebar navigation, project metadata form, BOM cart, saved projects manager, and all export/share/import logic
- **`products/*.html`** are embedded as iframes; each is a standalone product configurator
- **PostMessage API** carries BOM line-item data from product iframes to the parent hub
- **IndexedDB** stores saved projects, version history, and uploaded price lists (the one in use in full, earlier ones as compact price history) — all local, all private
- **LZString compression** encodes BOM state into shareable URLs without any server involvement
- **SKU convention** — internal SKUs use a `-DD` placeholder; the hub substitutes the correct term suffix (`-12`, `-36`, `-60`) at export time

---

## License

[MIT](LICENSE) — 2026 msalty
