# Mess Ledger

**Mess Ledger** is a production-quality, strictly offline-first Android application for hostel students to track personal mess consumption, browse menus and prices, verify mess bills, and share menus with fellow students **without any server, cloud database, or internet connection**.

## Key Capabilities

- **Strictly Offline & Private**: All consumption transactions, bills, payments, budgets, and audit logs live locally on your device in SQLite via Drift. Release builds explicitly exclude `android.permission.INTERNET`.
- **Multiple Mess Management**: Maintain independent menus, categories, pricing histories, meal packages, transactions, bills, and budgets for multiple messes, plus a consolidated **All Messes** dashboard.
- **Dedicated Menu Browser**: Browse menus grouped by category or in compact table view, search items, sort by name/price, inspect full historical and scheduled price history, and add items to consumption explicitly.
- **Individual Items & Fixed-Price Meal Packages**: Record individual items or fixed-price meal packages (which snapshot included components without double-charging them) alongside optional extras, meal sessions, and retrospective timestamps.
- **Deterministic Financial Math**: All monetary values use integer minor units (e.g. paise) and fixed-point milli-units (`1000 = 1.000`). IEEE-754 floating-point arithmetic is never used for money.
- **Server-Free Menu Sharing (`.messmenu` & QR)**:
  - Export menus as signed/checksummed `.messmenu` archives via Android Sharesheet, Bluetooth, nearby transfer, or local files — or as compact `MLM1:` QR codes for smaller menus.
  - Review detailed revision diffs (`Dal: ₹20 → ₹25`, new items, archived items) before applying updates.
  - Imported menus are read-only by default, preserve historical consumption prices, and can be cloned via **"Clone as My Own Mess"**.
  - Personal consumption records are **never** included in `.messmenu` exports.
- **Immutable History & Audit Trail**: Soft-voiding and replacement corrections preserve financial history and log SHA-256 hash-chained entries in `audit_logs`.
- **Analytics, Reconciliation & Budgets**: Monthly/yearly/custom reports, daily trend and 6-month charts, neutral mess-bill reconciliation with separate payment tracking, and monthly budgets with optional local notifications.
- **Local Backup & Exports**: Complete `.messledger` local backups (with optional PBKDF2-HMAC-SHA256 + AES-256-GCM password encryption and automatic pre-restore safety backups), Transaction/Menu/Price History CSVs, and offline Monthly PDF reports.

## Documentation Index

- [ARCHITECTURE.md](ARCHITECTURE.md) — Clean Architecture, layers, DI, offline guarantees
- [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md) — Relational Drift/SQLite schema, indexes, and migrations
- [IMPORT_EXPORT_FORMAT.md](IMPORT_EXPORT_FORMAT.md) — `.messmenu`, QR `MLM1:`, and `.messledger` specifications
- [TESTING.md](TESTING.md) — Automated unit, database, sharing, backup, performance, widget, and offline verification
- [RELEASE.md](RELEASE.md) — Android release signing, permissions audit, APK/AAB build, and Play Store Data Safety checklist
- [PRIVACY_POLICY.md](PRIVACY_POLICY.md) — Offline-only privacy policy
- [CHANGELOG.md](CHANGELOG.md) — Version history

## Free Android Installation & GitHub Distribution

Mess Ledger is distributed completely free with zero servers or ads via **GitHub Releases** (plus compatible with **Obtainium**, **F-Droid**, and **IzzyOnDroid** via `fastlane/metadata/android/en-US/`).

1. Push to GitHub and enable **Settings → Pages → Deploy from `main` (`/docs`)** so [docs/privacy.html](docs/privacy.html) is served over HTTPS.
2. Create a GitHub Release tagged `v1.0.0` and upload the signed APKs and `SHA256SUMS.txt` generated into `release_artifacts/v1.0.0/`.
3. Share the GitHub Releases page link with students directly, or via [Obtainium](https://obtainium.imranr.dev/) for automatic update checks.

## Development Setup

```powershell
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter build appbundle --release
```
