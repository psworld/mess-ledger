# Database Schema — Mess Ledger

- **Engine**: SQLite via Drift (`drift: ^2.36.0`, `drift_flutter: ^0.3.1`).
- **Schema Version**: `2` (includes tested `v1 → v2` non-destructive migration).
- **Foreign Keys**: Enforced (`PRAGMA foreign_keys = ON` on every connection open, verified with `PRAGMA foreign_key_check` after backup restoration).
- **Identifiers**: Stable UUID v4 strings for all primary keys.

## Tables

| Table | Purpose | Key Columns & Constraints |
|---|---|---|
| `messes` | Mess definitions & import provenance | `id` (PK), `name`, `currency_code` (`INR`), `timezone` (`Asia/Kolkata`), `origin_mess_id`, `source_revision`, `is_imported`, `is_archived`, `creator_label`, timestamps |
| `menu_categories` | Per-mess food categories | `id` (PK), `mess_id` (FK `RESTRICT`), `name`, `display_order`, `is_archived` |
| `menu_items` | Individual menu items | `id` (PK), `mess_id` (FK), `category_id` (FK), `item_name`, `default_unit`, `is_active`, `archived_at_utc` |
| `menu_item_price_history` | Historical, current & scheduled prices | `id` (PK), `mess_id` (FK), `menu_item_id` (FK), `price_in_paise >= 0`, `effective_from_utc`, `effective_until_utc`, `price_revision` |
| `meal_packages` | Fixed-price meal packages | `id` (PK), `mess_id` (FK), `package_name`, `is_active`, `archived_at_utc` |
| `meal_package_components` | Items included in a package | `id` (PK), `package_id` (FK), `menu_item_id` (FK), `default_quantity_milli > 0`, `unit_snapshot` |
| `meal_package_price_history` | Package price history | `id` (PK), `mess_id` (FK), `package_id` (FK), `price_in_paise >= 0`, `effective_from_utc`, `effective_until_utc`, `price_revision` |
| `meal_sessions` | Optional meal sessions | `id` (PK), `name`, `display_order`, `is_default`, `is_archived` |
| `consumption_transactions` | Unified private consumption ledger | `id` (PK), `mess_id` (FK), `transaction_type` (`INDIVIDUAL_ITEM` \| `MEAL_PACKAGE`), `menu_item_id`, `meal_package_id`, `meal_session_id`, name/category/package/unit snapshots, `quantity_milli > 0`, `unit_price_paise >= 0`, `total_price_paise >= 0`, `price_source`, `price_revision`, `consumed_at_utc`, `local_timezone`, `transaction_status` (`ACTIVE` \| `VOIDED` \| `CORRECTED`), `superseded_by_transaction_id`, `correction_reason`, `idempotency_key` (UNIQUE) |
| `package_consumption_components` | Non-chargeable snapshot of package items | `id` (PK), `package_transaction_id` (FK), `menu_item_origin_id`, `item_name_snapshot`, `quantity_milli > 0`, `unit_snapshot` |
| `audit_logs` | Immutable local hash-chained audit trail | `id` (PK), `entity_type`, `entity_id`, `action_type`, `old_value_json`, `new_value_json`, `reason`, `previous_entry_hash`, `entry_hash`, `performed_at_utc` |
| `bill_reconciliations` | Mess bill vs recorded consumption | `id` (PK), `mess_id` (FK), `billing_period_start_utc`, `billing_period_end_utc`, `reported_amount_paise >= 0`, `recorded_consumption_amount_paise >= 0`, `difference_paise`, `bill_date_utc` |
| `bill_payments` | Separate bill payment records | `id` (PK), `mess_id` (FK), `reconciliation_id` (FK `SET NULL`), `amount_paise > 0`, `paid_at_utc`, `payment_method`, `reference_note` |
| `budgets` | Per-mess, combined & category budgets | `id` (PK), `scope_type` (`MESS` \| `COMBINED` \| `CATEGORY`), `mess_id`, `category_id`, `monthly_limit_paise > 0`, `warning_threshold_percent`, `is_active` |
| `menu_import_records` | History of imported menu revisions | `id` (PK), `mess_id` (FK), `origin_mess_id`, `imported_revision`, `payload_checksum`, `creator_label`, `creator_fingerprint`, `signature_status`, `imported_at_utc` |

## Indexes

- `idx_tx_mess_consumed` (`mess_id, consumed_at_utc`)
- `idx_tx_mess_status_consumed` (`mess_id, transaction_status, consumed_at_utc`)
- `idx_tx_consumed_at` (`consumed_at_utc`)
- `idx_tx_item` (`menu_item_id`) and `idx_tx_package` (`meal_package_id`)
- `idx_item_price_lookup` (`menu_item_id, effective_from_utc, effective_until_utc`)
- `idx_pkg_price_lookup` (`package_id, effective_from_utc, effective_until_utc`)
- `idx_recon_mess_period` (`mess_id, billing_period_start_utc, billing_period_end_utc`)
- `idx_payments_mess_date` (`mess_id, paid_at_utc`)
- `idx_audit_entity` (`entity_type, entity_id`) and `idx_audit_time` (`performed_at_utc`)

## Migration Policy

- `onUpgrade` checks `sqlite_master` and `PRAGMA table_info(...)` before creating new tables, columns, or indexes so upgrades are idempotent and never drop or truncate user data.
- `schemaVersion 1 → 2` adds `meal_sessions`, `budgets`, `menu_import_records`, and `meal_session_id`/`meal_session_name_snapshot` on `consumption_transactions` while preserving all existing messes, menus, and transactions.
