# Import & Export Formats — Mess Ledger

## 1. Shared Menu Format (`.messmenu`)

**Purpose**: Server-free sharing of mess menu definitions and price histories between students. **Never** contains personal consumption transactions, bills, payments, or budgets.

### Container Structure
A ZIP archive (max 5 MB compressed, max 10 MB uncompressed, max 10 entries, path traversal & symlink checks enforced) containing strictly:

1. `manifest.json`:
   - `format_name`: `"mess_ledger_menu"`
   - `format_version`: `1`
   - `mess_uuid`: Stable UUID (`origin_mess_id`)
   - `mess_name`: String
   - `menu_revision`: Integer `>= 1`
   - `previous_revision`: Nullable integer
   - `exported_at_utc`: UTC epoch milliseconds
   - `currency_code`: ISO code (e.g. `"INR"`)
   - `timezone`: IANA timezone (e.g. `"Asia/Kolkata"`)
   - `counts`: `{ categories, items, item_prices, packages }`
   - `payload_checksum`: Lowercase hex SHA-256 of canonical `menu_payload.json`
   - `creator_label`: Optional string
2. `menu_payload.json`:
   - `description`, `location`
   - `categories[]`, `items[]`, `item_prices[]`, `packages[]`, `package_components[]`, `package_prices[]`
3. `signature.json` *(optional)*:
   - `algorithm`: `"Ed25519"`
   - `public_key`: Base64-encoded 32-byte Ed25519 public key
   - `fingerprint`: `XXXX-XXXX-XXXX-XXXX` derived from `SHA-256(public_key)`
   - `signature`: Base64-encoded 64-byte Ed25519 signature over `payload_checksum`

### QR Payload Format (`MLM1:`)
For compact menus (`<= 2200` encoded characters), the JSON bundle (`{ manifest, menu_payload, signature? }`) is compressed with `zlib` and encoded as `MLM1:<base64url>`. Larger menus return `null` from `tryExportQrPayload` and direct the user to `.messmenu` file transfer.

### Security & Revision Rules
- Rejects malformed JSON, non-UUID IDs, duplicate IDs, negative prices, invalid timezones, dangling category/item/package references, checksum mismatches, invalid Ed25519 signatures, and ZIP path-traversal entries.
- Rejects equal or lower `menu_revision` imports (blocks silent downgrades).
- Archives removed items/packages rather than deleting them, preserves historical prices, and leaves existing `consumption_transactions` untouched.

---

## 2. Complete Local Backup Format (`.messledger`)

**Purpose**: Full on-device disaster recovery and device migration via Android Storage Access Framework.

### Container Structure
A ZIP archive (max 50 MB compressed, max 100 MB uncompressed) containing:
1. `backup_manifest.json`:
   - `format_name`: `"mess_ledger_backup"`
   - `backup_version`: `1`
   - `db_schema_version`: `2`
   - `app_version`: `"1.0.0+1"`
   - `created_at_utc`, `default_currency`, `default_timezone`
   - `encrypted`: Boolean
   - `payload_checksum`: SHA-256 of plaintext canonical `payload.json`
   - `counts`: Record counts for all 15 SQLite tables
2. `payload.json` *(unencrypted)* **or** `payload.enc` *(encrypted)*:
   - Encrypted envelope uses **PBKDF2-HMAC-SHA256** (`100,000` iterations, random 16-byte salt) and **AES-256-GCM** (random 12-byte nonce + 16-byte authentication tag).
   - Lost passwords cannot be recovered.

### Restoration Safeguards
1. Validates archive structure, backup version, and schema version compatibility.
2. Decrypts (if encrypted) and verifies SHA-256 `payload_checksum`.
3. Shows preview with creation timestamp and record counts before user confirmation.
4. Automatically writes a local pre-restore safety backup in `safety_backups/`.
5. Restores all tables atomically, runs `PRAGMA foreign_key_check`, and records a `RESTORE` entry in `audit_logs`.
