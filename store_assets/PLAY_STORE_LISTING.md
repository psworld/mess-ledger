# Google Play Console Submission Kit — Mess Ledger

## 1. Release Bundle & Signing
- **AAB to upload:** `build/app/outputs/bundle/release/app-release.aab` (`versionCode: 1`, `versionName: "1.0.0"`, `applicationId: com.messledger.app`)
- **APK for direct QA install:** `build/app/outputs/flutter-apk/app-release.apk`
- **Target SDK:** `36` | **Min SDK:** `24` | **`INTERNET` permission:** Removed in release manifest

## 2. Main Store Listing Fields
- **App name (<=30 chars):** `Mess Ledger`
- **Short description (<=80 chars, currently 78 chars):**
  `Offline hostel mess meal & bill tracker with local backups and menu sharing.`
- **Full description (<=4000 chars):**
```text
Mess Ledger is a 100% offline personal mess consumption and expenditure ledger built for hostel students. Track meals across one or more campus messes, verify monthly mess bills, and share menus with hostelmates—without servers, accounts, or ads.

KEY FEATURES
• Multiple Mess Management: Maintain independent menus, price histories, meal packages, budgets, and transactions per mess, plus an All Messes combined dashboard.
• Pre-Installed & Custom Menus: Browse items comfortably by category, view historical prices, configure unit prices (piece, plate, bowl, glass, gram, litre, custom), and define fixed-price thali/combo packages without double-charging components.
• Fast One-Handed Meal Logging: Record multiple individual items or packages in seconds with accurate local timezone timestamps and optional meal sessions.
• Immutable Financial Ledger: Filter, sort, and group transaction history by date, week, month, mess, category, item, package, or meal session. Correct or void entries with an auditable trail.
• Analytics & Budgets: View monthly expenditure reports, daily charts, item/category/package breakdowns, zero-vs-missing day tracking, and optional monthly budget alerts.
• Mess Bill Reconciliation: Compare mess-demanded bills against your recorded consumption totals and track payments separately from expenditure.
• Server-Free Menu Sharing (.messmenu & QR): One student creates or updates a menu and shares a validated .messmenu file or QR code locally via Sharesheet or Bluetooth. Revision diffs show exact price updates and preserve historical consumption untouched. Personal records are never shared.
• Encrypted Local Backups & Reports: Save complete .messledger backups (with optional AES-256-GCM password encryption), CSV exports, and monthly PDF summaries strictly to local storage.

STRICTLY OFFLINE PRIVACY
• Zero servers, zero cloud sync, zero logins, zero ads, and zero trackers.
• Release builds require no INTERNET permission.
```

## 3. Store Graphics Included in `store_assets/`
- **App icon (512 × 512 PNG):** `store_assets/icon_512x512.png`
- **Feature graphic (1024 × 500 PNG):** `store_assets/feature_graphic_1024x500.png`
- **Phone screenshots:** `store_assets/screenshots/01_dashboard.png` .. `05_analytics.png`

## 4. App Content & Policy Declarations
- **App Category:** Finance (or Productivity)
- **Tags:** Personal Finance, Expense Tracker, Offline
- **Privacy Policy URL:** Upload `docs/privacy.html` (e.g., enable GitHub Pages on `/docs`) and paste its `https://...` URL in **App content → Privacy policy**.
- **Ads Declaration:** **No, my app does not contain ads.**
- **App Access:** **All functionality is available without special access / login.**
- **Content Rating (IARC):** All `No` (utilities/finance tracker, no user-generated public content, no location sharing, no purchases).
- **Target Audience:** Ages `18 and over` (or `16–18+` university/hostel students; do not select children under 13 unless you also satisfy Families Policy).
- **Data Safety Form:**
  - *Does your app collect or share any of the required user data types?* → **No**
  - *(Verify zero network transmission — release build strips `INTERNET` permission.)*
- **Government / Financial Features Declarations:** Personal offline expense tracking only (no banking, lending, crypto, payments, or server accounts).

## 5. Release Notes (`1.0.0`)
```text
Initial release of Mess Ledger:
• 100% offline personal mess consumption & expenditure ledger
• Multiple mess support with pre-installed sample menu (Pyar Chand Mess)
• Individual item pricing & fixed-price meal packages with price history
• Server-free .messmenu & QR menu sharing with revision previews
• History filtering/grouping, analytics, bill reconciliation, and budgets
• Local AES-256-GCM backups, CSV exports, and monthly PDF reports
```

## 6. Final Manual Steps in Google Play Console
1. Open https://play.google.com/console and create app **Mess Ledger**.
2. Complete **App content** (Privacy Policy HTTPS URL from `docs/privacy.html`, Ads, Content Rating, Target Audience, Data Safety).
3. Complete **Main store listing** using Section 2 & `store_assets/` graphics.
4. Enroll in **Play App Signing** (recommended default) when uploading `build/app/outputs/bundle/release/app-release.aab` to **Internal testing** / **Closed testing** first (personal developer accounts created after Nov 2023 require 12+ opted-in closed testers for 14 days before Production submission).
5. Promote tested release to **Production** for Play Store review.
