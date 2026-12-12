import 'package:drift/drift.dart';

@DataClassName('Mess')
@TableIndex(name: 'idx_messes_archived', columns: {#isArchived})
@TableIndex(name: 'idx_messes_origin', columns: {#originMessId})
class Messes extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get location => text().withDefault(const Constant(''))();
  TextColumn get currencyCode => text().withDefault(const Constant('INR'))();
  TextColumn get timezone => text().withDefault(const Constant('Asia/Kolkata'))();
  TextColumn get originMessId => text().nullable()();
  IntColumn get sourceRevision => integer().withDefault(const Constant(1))();
  BoolColumn get isImported => boolean().withDefault(const Constant(false))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  TextColumn get creatorLabel => text().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  IntColumn get lastImportedAtUtc => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(name: 'idx_categories_mess_order', columns: {#messId, #displayOrder})
class MenuCategories extends Table {
  TextColumn get id => text()();
  TextColumn get messId => text().references(Messes, #id, onDelete: KeyAction.restrict)();
  TextColumn get name => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  IntColumn get displayOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(name: 'idx_items_mess_cat_active', columns: {#messId, #categoryId, #isActive})
class MenuItems extends Table {
  TextColumn get id => text()();
  TextColumn get messId => text().references(Messes, #id, onDelete: KeyAction.restrict)();
  TextColumn get categoryId =>
      text().references(MenuCategories, #id, onDelete: KeyAction.restrict)();
  TextColumn get itemName => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get defaultUnit => text().withDefault(const Constant('plate'))();
  IntColumn get displayOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  IntColumn get archivedAtUtc => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(name: 'idx_item_price_lookup', columns: {#menuItemId, #effectiveFromUtc, #effectiveUntilUtc})
@TableIndex(name: 'idx_item_price_mess', columns: {#messId})
class MenuItemPriceHistory extends Table {
  TextColumn get id => text()();
  TextColumn get messId => text().references(Messes, #id, onDelete: KeyAction.restrict)();
  TextColumn get menuItemId =>
      text().references(MenuItems, #id, onDelete: KeyAction.restrict)();
  IntColumn get priceInPaise => integer()();
  IntColumn get effectiveFromUtc => integer()();
  IntColumn get effectiveUntilUtc => integer().nullable()();
  IntColumn get priceRevision => integer().withDefault(const Constant(1))();
  IntColumn get createdAtUtc => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (price_in_paise >= 0)'];
}

@TableIndex(name: 'idx_packages_mess_active', columns: {#messId, #isActive})
class MealPackages extends Table {
  TextColumn get id => text()();
  TextColumn get messId => text().references(Messes, #id, onDelete: KeyAction.restrict)();
  TextColumn get packageName => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  IntColumn get archivedAtUtc => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(name: 'idx_pkg_comp_package', columns: {#packageId})
class MealPackageComponents extends Table {
  TextColumn get id => text()();
  TextColumn get packageId =>
      text().references(MealPackages, #id, onDelete: KeyAction.restrict)();
  TextColumn get menuItemId =>
      text().references(MenuItems, #id, onDelete: KeyAction.restrict)();
  IntColumn get defaultQuantityMilli => integer()();
  TextColumn get unitSnapshot => text()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (default_quantity_milli > 0)'];
}

@TableIndex(name: 'idx_pkg_price_lookup', columns: {#packageId, #effectiveFromUtc, #effectiveUntilUtc})
@TableIndex(name: 'idx_pkg_price_mess', columns: {#messId})
class MealPackagePriceHistory extends Table {
  TextColumn get id => text()();
  TextColumn get messId => text().references(Messes, #id, onDelete: KeyAction.restrict)();
  TextColumn get packageId =>
      text().references(MealPackages, #id, onDelete: KeyAction.restrict)();
  IntColumn get priceInPaise => integer()();
  IntColumn get effectiveFromUtc => integer()();
  IntColumn get effectiveUntilUtc => integer().nullable()();
  IntColumn get priceRevision => integer().withDefault(const Constant(1))();
  IntColumn get createdAtUtc => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (price_in_paise >= 0)'];
}

class MealSessions extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get displayOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  IntColumn get createdAtUtc => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(name: 'idx_tx_mess_consumed', columns: {#messId, #consumedAtUtc})
@TableIndex(name: 'idx_tx_mess_status_consumed', columns: {#messId, #transactionStatus, #consumedAtUtc})
@TableIndex(name: 'idx_tx_consumed_at', columns: {#consumedAtUtc})
@TableIndex(name: 'idx_tx_item', columns: {#menuItemId})
@TableIndex(name: 'idx_tx_package', columns: {#mealPackageId})
class ConsumptionTransactions extends Table {
  TextColumn get id => text()();
  TextColumn get messId => text().references(Messes, #id, onDelete: KeyAction.restrict)();
  TextColumn get transactionType => text()();
  TextColumn get menuItemId =>
      text().nullable().references(MenuItems, #id, onDelete: KeyAction.restrict)();
  TextColumn get mealPackageId =>
      text().nullable().references(MealPackages, #id, onDelete: KeyAction.restrict)();
  TextColumn get mealSessionId =>
      text().nullable().references(MealSessions, #id, onDelete: KeyAction.setNull)();
  TextColumn get mealSessionNameSnapshot => text().nullable()();
  TextColumn get itemNameSnapshot => text()();
  TextColumn get categoryNameSnapshot => text().withDefault(const Constant(''))();
  TextColumn get packageNameSnapshot => text().nullable()();
  IntColumn get quantityMilli => integer()();
  TextColumn get unitSnapshot => text()();
  IntColumn get unitPricePaise => integer()();
  IntColumn get totalPricePaise => integer()();
  TextColumn get priceSource => text()();
  IntColumn get priceRevision => integer().withDefault(const Constant(1))();
  IntColumn get consumedAtUtc => integer()();
  TextColumn get localTimezone => text().withDefault(const Constant('Asia/Kolkata'))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get transactionStatus => text().withDefault(const Constant('ACTIVE'))();
  TextColumn get supersededByTransactionId => text().nullable()();
  TextColumn get correctionReason => text().nullable()();
  TextColumn get importStatus => text().withDefault(const Constant('LOCAL'))();
  TextColumn get idempotencyKey => text().unique()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'CHECK (quantity_milli > 0)',
        'CHECK (unit_price_paise >= 0)',
        'CHECK (total_price_paise >= 0)',
      ];
}

@TableIndex(name: 'idx_pkg_tx_comp_tx', columns: {#packageTransactionId})
class PackageConsumptionComponents extends Table {
  TextColumn get id => text()();
  TextColumn get packageTransactionId => text().references(
        ConsumptionTransactions,
        #id,
        onDelete: KeyAction.restrict,
      )();
  TextColumn get menuItemOriginId => text().nullable()();
  TextColumn get itemNameSnapshot => text()();
  IntColumn get quantityMilli => integer()();
  TextColumn get unitSnapshot => text()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (quantity_milli > 0)'];
}

@TableIndex(name: 'idx_audit_entity', columns: {#entityType, #entityId})
@TableIndex(name: 'idx_audit_time', columns: {#performedAtUtc})
class AuditLogs extends Table {
  TextColumn get id => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get actionType => text()();
  TextColumn get oldValueJson => text().nullable()();
  TextColumn get newValueJson => text().nullable()();
  TextColumn get reason => text().nullable()();
  TextColumn get previousEntryHash => text().nullable()();
  TextColumn get entryHash => text()();
  IntColumn get performedAtUtc => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(name: 'idx_recon_mess_period', columns: {#messId, #billingPeriodStartUtc, #billingPeriodEndUtc})
class BillReconciliations extends Table {
  TextColumn get id => text()();
  TextColumn get messId => text().references(Messes, #id, onDelete: KeyAction.restrict)();
  IntColumn get billingPeriodStartUtc => integer()();
  IntColumn get billingPeriodEndUtc => integer()();
  IntColumn get reportedAmountPaise => integer()();
  IntColumn get recordedConsumptionAmountPaise => integer()();
  IntColumn get differencePaise => integer()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get billDateUtc => integer()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'CHECK (reported_amount_paise >= 0)',
        'CHECK (recorded_consumption_amount_paise >= 0)',
      ];
}

@TableIndex(name: 'idx_payments_mess_date', columns: {#messId, #paidAtUtc})
@TableIndex(name: 'idx_payments_recon', columns: {#reconciliationId})
class BillPayments extends Table {
  TextColumn get id => text()();
  TextColumn get messId => text().references(Messes, #id, onDelete: KeyAction.restrict)();
  TextColumn get reconciliationId => text()
      .nullable()
      .references(BillReconciliations, #id, onDelete: KeyAction.setNull)();
  IntColumn get amountPaise => integer()();
  IntColumn get paidAtUtc => integer()();
  TextColumn get paymentMethod => text().withDefault(const Constant('UPI'))();
  TextColumn get referenceNote => text().withDefault(const Constant(''))();
  IntColumn get createdAtUtc => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (amount_paise > 0)'];
}

@TableIndex(name: 'idx_budgets_scope_mess', columns: {#scopeType, #messId})
class Budgets extends Table {
  TextColumn get id => text()();
  TextColumn get scopeType => text()();
  TextColumn get messId =>
      text().nullable().references(Messes, #id, onDelete: KeyAction.restrict)();
  TextColumn get categoryId =>
      text().nullable().references(MenuCategories, #id, onDelete: KeyAction.restrict)();
  IntColumn get monthlyLimitPaise => integer()();
  IntColumn get warningThresholdPercent =>
      integer().withDefault(const Constant(80))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (monthly_limit_paise > 0)'];
}

@TableIndex(name: 'idx_imports_mess_rev', columns: {#messId, #importedRevision})
class MenuImportRecords extends Table {
  TextColumn get id => text()();
  TextColumn get messId => text().references(Messes, #id, onDelete: KeyAction.restrict)();
  TextColumn get originMessId => text()();
  IntColumn get importedRevision => integer()();
  TextColumn get payloadChecksum => text()();
  TextColumn get creatorLabel => text().nullable()();
  TextColumn get creatorFingerprint => text().nullable()();
  TextColumn get signatureStatus => text().withDefault(const Constant('UNSIGNED'))();
  IntColumn get importedAtUtc => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
