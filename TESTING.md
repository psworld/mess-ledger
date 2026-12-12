# Testing & Quality Assurance — Mess Ledger

## Test Suites

- **`test/core/money_math_test.dart`**: Deterministic integer paise rounding, milli-unit quantity parsing/formatting, currency formatting, negative/overflow validation.
- **`test/core/database_test.dart`**: Meal session seeding, multi-mess isolation, historical price preservation across date boundaries, meal package component snapshots without double-charging, idempotency duplicate prevention, transaction correction & voiding, SHA-256 audit hash-chain verification, foreign key checks, and SQLite `v1 → v2` migration preservation.
- **`test/core/performance_test.dart`**: Populates 1,000 menu items and 10,000 consumption transactions and verifies aggregation, item breakdown, and paginated history queries execute within 2 seconds.
- **`test/features/analytics_reconciliation_test.dart`**: Period analytics, zero-spend vs days-without-records coverage, package vs individual totals, mess-isolated bill reconciliation, payment separation, and budget utilization.
- **`test/features/sharing_test.dart`**: `.messmenu` export without personal consumption leakage, Revision 1 → Revision 2 diff & update, historical price preservation on recipient device, read-only enforcement, `"Clone as My Own Mess"`, QR payload roundtrip & capacity cutoff, and rejection of malformed/tampered/path-traversal/negative-price inputs.
- **`test/features/backup_export_test.dart`**: Unencrypted and PBKDF2 + AES-256-GCM encrypted `.messledger` backup/restore roundtrips, wrong-password rejection, corrupted checksum rejection, Transaction/Menu/Price History CSVs, and offline Monthly PDF generation.
- **`test/widget_test.dart` & `test/features/screens_widget_test.dart`**: End-to-end UI flows across Welcome empty state, Dashboard (single mess & All Messes), Mess Switcher, Menu browsing, Item detail sheet (`Add to Consumption`), Quick Consumption Entry, History, Analytics, Sharing, Reconciliation, Backup & Exports, and Settings.
- **`test/features/full_lifecycle_test.dart`** & **`integration_test/app_workflow_test.dart`**: Full 16-step offline lifecycle (create mess/menu/package, export `.messmenu`, import into clean DB, record consumption, update price, export/import Rev 2, verify historical total unchanged, monthly report, encrypted `.messledger` backup/restore).

## Verification Notes

- `flutter analyze` and `flutter test` execute all unit, database, migration, sharing, backup/export, 10k-row performance, widget, and 16-step lifecycle tests cleanly (21 tests passed).
- `flutter test integration_test/app_workflow_test.dart -d RZCRC01XY7E` passed on physical device `SM G781B` (Android 13, API 33), and `build\app\outputs\flutter-apk\app-release.apk` installed and launched cleanly (`com.messledger.app`, `versionCode=1`, `targetSdk=36`, no `android.permission.INTERNET`).

## Commands

```powershell
flutter analyze
flutter test
flutter test integration_test/app_workflow_test.dart -d <emulator-id>
```
