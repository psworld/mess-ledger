# Changelog

## 1.0.0+1 (2026-12-12)

### Added
- **Offline-First SQLite + Drift Database (Schema v2)** with 15 normalized tables, indexes, foreign keys, `v1 → v2` migration, and SHA-256 hash-chained `audit_logs`.
- **Multiple Mess Management**: Create, edit, archive, restore, clone, and safely delete empty messes; horizontal `MessSwitcherBar` and consolidated **All Messes** dashboard.
- **Dedicated Menu Browser**: Comfortable grouped list & compact table modes, category chips, search, alphabetical/price sorting, full item price history sheet, and explicit `Add to Consumption` action.
- **Meal Packages & Deterministic Pricing**: Integer minor-unit (`paise`) and milli-unit (`quantity_milli`) calculations, historical & future-effective price records, and package component snapshots without double-charging.
- **Quick Consumption Entry**: One-handed batch selection for individual items and meal packages, editable date/time, optional meal sessions, confirmation sheet, and idempotency duplicate protection.
- **Chronological History Ledger**: Paginated SQL-backed filtering, sorting, grouping with subtotals, and auditable transaction correction/voiding.
- **Financial Analytics**: Monthly/yearly/custom reports, item/category/package breakdowns, daily trend & 6-month charts, and explicit recorded vs unrecorded day tracking.
- **Bill Reconciliation & Budgets**: Neutral variance calculation per mess, separate payment ledger, and monthly/combined/category budgets with local notifications.
- **Server-Free Menu Sharing**: `.messmenu` ZIP export/import via Sharesheet/SAF, optional Ed25519 signatures, `MLM1:` QR generation & scanning, revision diff previews, downgrade blocking, and `"Clone as My Own Mess"`.
- **Local Backup & Exports**: `.messledger` full backup/restore with optional PBKDF2-HMAC-SHA256 + AES-256-GCM encryption, automatic pre-restore safety backups, Transaction/Menu/Price History CSVs, and offline Monthly PDF reports.
- **Security & Settings**: Local biometric/device app lock, theme/currency/timezone/date/time preferences, and Android release APK/AAB configuration without `INTERNET` permission.
