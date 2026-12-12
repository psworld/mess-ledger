# Architecture — Mess Ledger

## 1. Core Architectural Constraints

- **Zero-Server / Offline-Only**: No Firebase, Supabase, REST/GraphQL APIs, cloud sync, remote analytics, crash reporting, ads, or Google Drive backup (`android:allowBackup="false"`).
- **No Internet Permission in Release**: `android/app/src/release/AndroidManifest.xml` uses `tools:node="remove"` on `android.permission.INTERNET` so no transitive plugin can add network access to release builds.
- **Local Data Isolation**:
  - Personal financial records (`consumption_transactions`, `bill_reconciliations`, `bill_payments`, `budgets`, `audit_logs`) stay strictly on the user's device.
  - Shared menu packages (`.messmenu` and `MLM1:` QR payloads) export only menu definitions and never touch personal records.
  - Transactions of different messes are isolated by `mess_id` and validated at DAO boundaries.

## 2. Project Structure

```text
lib/
  app/
    app.dart                  # MultiProvider DI + Material 3 root + AppLockGate
    router.dart               # GoRouter StatefulShellRoute (5 tabs) + secondary routes
    theme/app_theme.dart      # Material 3 light/dark themes & tabular figure typography
  core/
    backup/                   # .messledger encrypted backup/restore + CSV/PDF exports
    database/                 # Drift AppDatabase, tables, enums, v1->v2 migration, 8 DAOs
    errors/app_exception.dart # Typed domain, validation, import, backup, integrity errors
    formatters/               # Integer minor-unit CurrencyFormatter
    security/                 # HashUtils (SHA-256), SigningService (Ed25519), AppLockGate
    sharing/                  # .messmenu codec, untrusted input validator, revision differ, QR
    utilities/                # MoneyMath (int paise & milli-units), TimezoneHelper, IdGenerator
    widgets/                  # MessSwitcherBar, CurrencyText, EmptyState, confirm dialog
  features/
    analytics/                # AnalyticsService + fl_chart trends & breakdowns
    backup/                   # Local backup/restore & CSV/PDF export UI
    consumption/              # ConsumptionCartController + one-handed entry screen
    history/                  # Paginated SQL-backed ledger, filters, grouping, void/correct UI
    menu/                     # Menu browsing (comfortable/compact), item details, price & package dialogs
    messes/                   # MessController, Dashboard (single & All Messes), Mess Management
    reconciliation/           # Bill reconciliation, payment tracking, Budgets & local notifications
    settings/                 # PreferencesService, Settings UI, Audit Log chain viewer
    sharing/                  # Offline .messmenu / JSON / QR export & import preview UI
```

## 3. State Management & Data Flow

- **Database Layer (`AppDatabase` + DAOs)**: Owns SQLite transactions, foreign keys (`PRAGMA foreign_keys = ON`), indexes, price-history interval integrity, idempotency checks, and SHA-256 hash-chained `audit_logs`.
- **Service Layer**:
  - `MenuSharingService` & `SigningService` handle `.messmenu` ZIP serialization, untrusted payload validation, Ed25519 signing/verification, QR encoding, and revision diffing.
  - `BackupService` & `ExportService` handle `.messledger` snapshots, PBKDF2-HMAC-SHA256 + AES-256-GCM encryption, pre-restore safety backups, CSVs, and offline PDFs.
  - `AnalyticsService` computes period summaries, item/category/package breakdowns, and recorded-vs-unrecorded day coverage.
- **Controller Layer (`ChangeNotifier` + `Provider`)**:
  - `MessController` manages active/archived messes, selected mess (`null` = All Messes), and broadcasts `dataVersion` updates across screens.
  - `ConsumptionCartController` holds pending items/packages across navigation from Menu details to Quick Entry.
  - `PreferencesService` persists local UI and ledger defaults in `SharedPreferences`.
- **Presentation Layer**: Stateless/stateful Material 3 widgets free of raw SQL or monetary floating-point math.

## 4. Key Architectural Decisions

1. **Integer Minor Units & Milli-Unit Quantities**: Prices are stored as `int` minor units (`price_in_paise`) and quantities as `int` milli-units (`quantity_milli`, `1000 = 1.000`). Totals use `BigInt` intermediate products with deterministic half-up rounding in `MoneyMath`.
2. **Read-Only Shared Menus with Explicit Clone**: Imported menus (`is_imported = true`) reject local price/item edits so future `.messmenu` revisions merge cleanly by stable UUID without overwriting user edits. Users wishing to customize a shared menu independently use **Clone as My Own Mess**.
3. **Local Audit Chain Disclosure**: `audit_logs` links entries via SHA-256 hashes (`previous_entry_hash` + `entry_hash`) to detect accidental modification or corruption. The UI and docs explicitly note that local device records are not tamper-proof legal evidence.
