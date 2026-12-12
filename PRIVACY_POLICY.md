# Privacy Policy — Mess Ledger

**Effective Date**: December 12, 2026

## 1. Offline-Only Design

**Mess Ledger** is a strictly offline Android application. The application does not connect to any developer-operated server, cloud database, analytics service, advertising network, or remote crash-reporting service. Release builds of Mess Ledger do not request the Android `INTERNET` permission.

## 2. Data Stored Locally on Your Device

All data you enter in Mess Ledger is stored exclusively on your device in a local SQLite database and local application preferences:
- Mess profiles, menus, categories, food items, prices, and meal packages.
- Personal meal consumption records, timestamps, notes, and audit logs.
- Mess bill reconciliation entries, payment records, and monthly budgets.

No account registration or login is required.

## 3. Manual Offline Menu Sharing (`.messmenu` & QR)

When you explicitly choose **Export / Share Menu**, Mess Ledger creates a `.messmenu` file or QR code containing **only** mess metadata, categories, food items, prices, and meal packages (plus an optional creator label and local Ed25519 signature fingerprint if enabled). Personal consumption history, bill reconciliations, payments, and budgets are **never** included in shared menu exports.

Transferring a `.messmenu` file via Android's Sharesheet, Bluetooth, or another transfer app you choose is handled by your operating system and the selected transfer app.

## 4. Local Backups & Exports

Complete `.messledger` backups (optionally encrypted with a password you choose), CSV exports, and PDF reports are saved only to local locations you select through Android's Storage Access Framework or shared via your chosen app. Android cloud Auto Backup is disabled (`android:allowBackup="false"`). If you encrypt a backup with a password, Mess Ledger cannot recover a lost password.

## 5. Device Permissions

- **Camera** (`CAMERA`, optional): Used solely when you choose to scan a menu QR code.
- **Notifications** (`POST_NOTIFICATIONS`, optional): Used solely for local on-device monthly budget threshold alerts.
- **Biometrics / Device Lock** (`USE_BIOMETRIC`, optional): Used solely when you enable local app lock in Settings.
