enum TransactionType {
  individualItem('INDIVIDUAL_ITEM'),
  mealPackage('MEAL_PACKAGE');

  const TransactionType(this.dbValue);
  final String dbValue;

  static TransactionType fromDb(String value) =>
      values.firstWhere((e) => e.dbValue == value, orElse: () => individualItem);
}

enum PriceSource {
  currentLocal('CURRENT_LOCAL', 'Current local menu'),
  importedShared('IMPORTED_SHARED', 'Imported shared menu'),
  cachedPreviousRevision('CACHED_PREVIOUS_REVISION', 'Cached previous revision'),
  manualOverride('MANUAL_OVERRIDE', 'User-entered manual price'),
  historicalSelected('HISTORICAL_SELECTED', 'Historical menu price');

  const PriceSource(this.dbValue, this.label);
  final String dbValue;
  final String label;

  static PriceSource fromDb(String value) =>
      values.firstWhere((e) => e.dbValue == value, orElse: () => currentLocal);
}

enum TransactionStatus {
  active('ACTIVE', 'Active'),
  voided('VOIDED', 'Voided'),
  corrected('CORRECTED', 'Corrected');

  const TransactionStatus(this.dbValue, this.label);
  final String dbValue;
  final String label;

  static TransactionStatus fromDb(String value) =>
      values.firstWhere((e) => e.dbValue == value, orElse: () => active);
}

enum RecordImportStatus {
  local('LOCAL'),
  restored('RESTORED');

  const RecordImportStatus(this.dbValue);
  final String dbValue;

  static RecordImportStatus fromDb(String value) =>
      values.firstWhere((e) => e.dbValue == value, orElse: () => local);
}

enum BudgetScopeType {
  mess('MESS', 'Per Mess'),
  combined('COMBINED', 'All Messes Combined'),
  category('CATEGORY', 'Category');

  const BudgetScopeType(this.dbValue, this.label);
  final String dbValue;
  final String label;

  static BudgetScopeType fromDb(String value) =>
      values.firstWhere((e) => e.dbValue == value, orElse: () => mess);
}

enum SignatureVerificationStatus {
  unsigned('UNSIGNED', 'Unsigned (SHA-256 integrity only)'),
  verified('VERIFIED', 'Ed25519 signature verified'),
  invalid('INVALID', 'Invalid signature');

  const SignatureVerificationStatus(this.dbValue, this.label);
  final String dbValue;
  final String label;

  static SignatureVerificationStatus fromDb(String value) =>
      values.firstWhere((e) => e.dbValue == value, orElse: () => unsigned);
}

abstract final class FoodUnits {
  static const List<String> defaults = [
    'piece',
    'plate',
    'bowl',
    'cup',
    'glass',
    'serving',
    'kg',
    'g',
    'L',
    'mL',
  ];
}
