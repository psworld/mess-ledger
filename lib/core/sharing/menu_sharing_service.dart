import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/sharing_dao.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/formatters/currency_formatter.dart';
import 'package:mess_ledger/core/security/hash_utils.dart';
import 'package:mess_ledger/core/security/signing_service.dart';
import 'package:mess_ledger/core/utilities/id_generator.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';

class MenuManifest {
  const MenuManifest({
    required this.formatName,
    required this.formatVersion,
    required this.originMessId,
    required this.messName,
    required this.menuRevision,
    this.previousRevision,
    required this.exportedAtUtc,
    required this.currencyCode,
    required this.timezone,
    required this.categoryCount,
    required this.itemCount,
    required this.priceCount,
    required this.packageCount,
    required this.payloadChecksum,
    this.creatorLabel,
  });

  final String formatName;
  final int formatVersion;
  final String originMessId;
  final String messName;
  final int menuRevision;
  final int? previousRevision;
  final int exportedAtUtc;
  final String currencyCode;
  final String timezone;
  final int categoryCount;
  final int itemCount;
  final int priceCount;
  final int packageCount;
  final String payloadChecksum;
  final String? creatorLabel;

  Map<String, Object?> toJson() => {
        'format_name': formatName,
        'format_version': formatVersion,
        'mess_uuid': originMessId,
        'mess_name': messName,
        'menu_revision': menuRevision,
        'previous_revision': previousRevision,
        'exported_at_utc': exportedAtUtc,
        'currency_code': currencyCode,
        'timezone': timezone,
        'counts': {
          'categories': categoryCount,
          'items': itemCount,
          'item_prices': priceCount,
          'packages': packageCount,
        },
        'payload_checksum': payloadChecksum,
        'creator_label': creatorLabel,
      };
}

class ParsedMenuPackage {
  const ParsedMenuPackage({
    required this.manifest,
    required this.bundle,
    required this.signatureStatus,
    this.creatorFingerprint,
  });

  final MenuManifest manifest;
  final SharedMenuExportBundle bundle;
  final SignatureVerificationStatus signatureStatus;
  final String? creatorFingerprint;
}

class PriceChangeSummary {
  const PriceChangeSummary({
    required this.name,
    required this.oldPricePaise,
    required this.newPricePaise,
    required this.unit,
  });

  final String name;
  final int oldPricePaise;
  final int newPricePaise;
  final String unit;
}

class MenuImportPreview {
  const MenuImportPreview({
    required this.parsed,
    required this.isUpdate,
    required this.existingMess,
    required this.canImport,
    this.blockingReason,
    required this.priceChanges,
    required this.unchangedItemCount,
    required this.newItemNames,
    required this.archivedItemNames,
    required this.newPackageNames,
    required this.archivedPackageNames,
  });

  final ParsedMenuPackage parsed;
  final bool isUpdate;
  final Mess? existingMess;
  final bool canImport;
  final String? blockingReason;
  final List<PriceChangeSummary> priceChanges;
  final int unchangedItemCount;
  final List<String> newItemNames;
  final List<String> archivedItemNames;
  final List<String> newPackageNames;
  final List<String> archivedPackageNames;
}

class MenuSharingService {
  MenuSharingService(this._db, this._signingService);

  final AppDatabase _db;
  final SigningService _signingService;

  static const String formatName = 'mess_ledger_menu';
  static const int currentFormatVersion = 1;
  static const String qrPrefix = 'MLM1:';
  static const int maxCompressedArchiveBytes = 5 * 1024 * 1024;
  static const int maxUncompressedBytes = 10 * 1024 * 1024;
  static const int maxQrStringLength = 2200;

  Future<Uint8List> exportMessMenuBytes(
    String messId, {
    bool signWithCreatorKey = true,
  }) async {
    final bundle = await _db.sharingDao.loadMenuExportBundle(messId);
    final payloadMap = _bundleToPayloadMap(bundle);
    final payloadJson = HashUtils.canonicalJson(payloadMap);
    final checksum = HashUtils.sha256String(payloadJson);
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;

    final manifest = MenuManifest(
      formatName: formatName,
      formatVersion: currentFormatVersion,
      originMessId: bundle.originMessId,
      messName: bundle.messName,
      menuRevision: bundle.menuRevision,
      previousRevision: bundle.menuRevision > 1 ? bundle.menuRevision - 1 : null,
      exportedAtUtc: now,
      currencyCode: bundle.currencyCode,
      timezone: bundle.timezone,
      categoryCount: bundle.categories.length,
      itemCount: bundle.items.length,
      priceCount: bundle.itemPrices.length,
      packageCount: bundle.packages.length,
      payloadChecksum: checksum,
      creatorLabel: bundle.creatorLabel,
    );

    final archive = Archive();
    final manifestBytes = utf8.encode(HashUtils.canonicalJson(manifest.toJson()));
    final payloadBytes = utf8.encode(payloadJson);
    archive.addFile(ArchiveFile('manifest.json', manifestBytes.length, manifestBytes));
    archive.addFile(ArchiveFile('menu_payload.json', payloadBytes.length, payloadBytes));

    if (signWithCreatorKey) {
      final sig = await _signingService.signPayloadDigest(checksum);
      final sigBytes = utf8.encode(HashUtils.canonicalJson(sig.toJson()));
      archive.addFile(ArchiveFile('signature.json', sigBytes.length, sigBytes));
    }

    final encoded = ZipEncoder().encode(archive);
    return Uint8List.fromList(encoded);
  }

  Future<String> exportJsonBundleString(String messId, {bool signWithCreatorKey = true}) async {
    final bundle = await _db.sharingDao.loadMenuExportBundle(messId);
    final payloadMap = _bundleToPayloadMap(bundle);
    final payloadJson = HashUtils.canonicalJson(payloadMap);
    final checksum = HashUtils.sha256String(payloadJson);
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;

    final manifest = MenuManifest(
      formatName: formatName,
      formatVersion: currentFormatVersion,
      originMessId: bundle.originMessId,
      messName: bundle.messName,
      menuRevision: bundle.menuRevision,
      previousRevision: bundle.menuRevision > 1 ? bundle.menuRevision - 1 : null,
      exportedAtUtc: now,
      currencyCode: bundle.currencyCode,
      timezone: bundle.timezone,
      categoryCount: bundle.categories.length,
      itemCount: bundle.items.length,
      priceCount: bundle.itemPrices.length,
      packageCount: bundle.packages.length,
      payloadChecksum: checksum,
      creatorLabel: bundle.creatorLabel,
    );

    CreatorSignature? sig;
    if (signWithCreatorKey) {
      sig = await _signingService.signPayloadDigest(checksum);
    }

    return jsonEncode({
      'manifest': manifest.toJson(),
      'menu_payload': payloadMap,
      if (sig != null) 'signature': sig.toJson(),
    });
  }

  /// Returns a compact QR string prefixed with `MLM1:` if the menu fits safely in a QR code;
  /// returns null if the menu is too large and requires `.messmenu` file sharing.
  Future<String?> tryExportQrPayload(String messId) async {
    final jsonString = await exportJsonBundleString(messId, signWithCreatorKey: true);
    final compressed = zlib.encode(utf8.encode(jsonString));
    final encoded = '$qrPrefix${base64UrlEncode(compressed)}';
    if (encoded.length > maxQrStringLength) {
      return null;
    }
    return encoded;
  }

  Future<ParsedMenuPackage> parseUntrustedInputBytes(Uint8List bytes) async {
    if (bytes.isEmpty) {
      throw const ImportValidationException('Selected file is empty.');
    }
    if (bytes.length > maxCompressedArchiveBytes) {
      throw const ImportValidationException('Menu file exceeds 5 MB maximum allowed size.');
    }

    // Detect JSON vs ZIP safely by inspecting leading bytes.
    final trimmedPrefix = utf8.decode(
      bytes.take(64).toList(),
      allowMalformed: true,
    ).trimLeft();
    if (trimmedPrefix.startsWith('{')) {
      final rawJson = utf8.decode(bytes);
      return parseJsonBundleString(rawJson);
    }

    late final Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(bytes, verify: true);
    } catch (e) {
      throw ImportValidationException('Corrupt or unsupported .messmenu archive.', cause: e);
    }

    if (archive.files.isEmpty || archive.files.length > 10) {
      throw const ImportValidationException('Unexpected archive structure.');
    }

    const allowedEntries = {'manifest.json', 'menu_payload.json', 'signature.json'};
    final entryMap = <String, Uint8List>{};
    var totalUncompressed = 0;

    for (final file in archive.files) {
      if (!file.isFile || file.isSymbolicLink) {
        throw const ImportValidationException('Archive contains disallowed directory or link entries.');
      }
      final name = file.name;
      if (name.contains('..') ||
          name.startsWith('/') ||
          name.startsWith('\\') ||
          !allowedEntries.contains(name)) {
        throw ImportValidationException('Archive contains disallowed entry "$name".');
      }
      if (file.size > maxUncompressedBytes) {
        throw const ImportValidationException('Archive entry exceeds safe size limit.');
      }
      totalUncompressed += file.size;
      if (totalUncompressed > maxUncompressedBytes) {
        throw const ImportValidationException('Uncompressed archive exceeds safe size limit.');
      }
      final content = file.content;
      entryMap[name] = Uint8List.fromList(content);
    }

    final manifestBytes = entryMap['manifest.json'];
    final payloadBytes = entryMap['menu_payload.json'];
    if (manifestBytes == null || payloadBytes == null) {
      throw const ImportValidationException(
        'Missing manifest.json or menu_payload.json in .messmenu file.',
      );
    }

    return _parseComponents(
      manifestRaw: utf8.decode(manifestBytes),
      payloadRaw: utf8.decode(payloadBytes),
      signatureRaw: entryMap['signature.json'] == null
          ? null
          : utf8.decode(entryMap['signature.json']!),
    );
  }

  Future<ParsedMenuPackage> parseQrString(String qrData) async {
    final trimmed = qrData.trim();
    if (!trimmed.startsWith(qrPrefix)) {
      if (trimmed.startsWith('{')) {
        return parseJsonBundleString(trimmed);
      }
      throw const ImportValidationException(
        'QR code is not a valid Mess Ledger menu payload (expected MLM1: prefix).',
      );
    }
    try {
      final b64 = trimmed.substring(qrPrefix.length);
      final compressed = base64Url.decode(b64);
      if (compressed.length > maxCompressedArchiveBytes) {
        throw const ImportValidationException('QR payload exceeds size limit.');
      }
      final decompressed = zlib.decode(compressed);
      if (decompressed.length > maxUncompressedBytes) {
        throw const ImportValidationException('Decompressed QR payload exceeds safe size limit.');
      }
      return await parseJsonBundleString(utf8.decode(decompressed));
    } catch (e) {
      if (e is ImportValidationException) rethrow;
      throw ImportValidationException('Failed to decode menu QR payload.', cause: e);
    }
  }

  Future<ParsedMenuPackage> parseJsonBundleString(String jsonStr) async {
    if (jsonStr.length > maxUncompressedBytes) {
      throw const ImportValidationException('Menu JSON exceeds maximum allowed size.');
    }
    final decoded = _decodeJsonMap(jsonStr, 'menu bundle');
    final manifestMap = _requireMap(decoded['manifest'], 'manifest');
    final payloadMap = _requireMap(decoded['menu_payload'], 'menu_payload');
    final sigMap = decoded['signature'] == null
        ? null
        : _requireMap(decoded['signature'], 'signature');

    return _parseComponents(
      manifestRaw: jsonEncode(manifestMap),
      payloadRaw: jsonEncode(payloadMap),
      signatureRaw: sigMap == null ? null : jsonEncode(sigMap),
    );
  }

  Future<ParsedMenuPackage> _parseComponents({
    required String manifestRaw,
    required String payloadRaw,
    String? signatureRaw,
  }) async {
    final manifestMap = _decodeJsonMap(manifestRaw, 'manifest.json');
    final payloadMap = _decodeJsonMap(payloadRaw, 'menu_payload.json');

    final fmt = _requireString(manifestMap['format_name'], 'format_name');
    if (fmt != formatName) {
      throw ImportValidationException('Unsupported format "$fmt".');
    }
    final version = _requireInt(manifestMap['format_version'], 'format_version');
    if (version != currentFormatVersion) {
      throw ImportValidationException('Unsupported .messmenu format version $version.');
    }

    final expectedChecksum = _requireString(manifestMap['payload_checksum'], 'payload_checksum');
    final recomputedChecksum = HashUtils.sha256String(HashUtils.canonicalJson(payloadMap));
    if (expectedChecksum != recomputedChecksum) {
      throw const ImportValidationException(
        'Checksum mismatch: this menu file appears corrupted or modified.',
      );
    }

    final originMessId = _requireUuid(manifestMap['mess_uuid'], 'mess_uuid');
    final messName = _requireString(manifestMap['mess_name'], 'mess_name');
    final menuRevision = _requireInt(manifestMap['menu_revision'], 'menu_revision', min: 1);
    final prevRevision = manifestMap['previous_revision'] == null
        ? null
        : _requireInt(manifestMap['previous_revision'], 'previous_revision', min: 0);
    final exportedAtUtc = _requireInt(manifestMap['exported_at_utc'], 'exported_at_utc', min: 0);
    final currencyCode = _requireString(manifestMap['currency_code'], 'currency_code').toUpperCase();
    final timezone = _requireString(manifestMap['timezone'], 'timezone');
    if (!TimezoneHelper.isValidTimezone(timezone)) {
      throw ImportValidationException('Unsupported timezone "$timezone".');
    }
    final creatorLabel = manifestMap['creator_label'] is String
        ? (manifestMap['creator_label'] as String).trim()
        : null;

    var signatureStatus = SignatureVerificationStatus.unsigned;
    String? fingerprint;
    if (signatureRaw != null) {
      final sigMap = _decodeJsonMap(signatureRaw, 'signature.json');
      final alg = _requireString(sigMap['algorithm'], 'algorithm');
      if (alg != 'Ed25519') {
        throw ImportValidationException('Unsupported signature algorithm "$alg".');
      }
      final pubB64 = _requireString(sigMap['public_key'], 'public_key');
      final sigB64 = _requireString(sigMap['signature'], 'signature');
      final ok = await SigningService.verifyPayloadDigest(
        sha256Hex: recomputedChecksum,
        publicKeyBase64: pubB64,
        signatureBase64: sigB64,
      );
      if (!ok) {
        throw const ImportValidationException(
          'Digital signature verification failed. This menu file may have been tampered with.',
        );
      }
      signatureStatus = SignatureVerificationStatus.verified;
      fingerprint = SigningService.fingerprintForPublicKey(base64Decode(pubB64));
    }

    final bundle = _validateAndBuildBundle(
      payloadMap: payloadMap,
      originMessId: originMessId,
      messName: messName,
      menuRevision: menuRevision,
      currencyCode: currencyCode,
      timezone: timezone,
      creatorLabel: creatorLabel,
    );

    final manifest = MenuManifest(
      formatName: fmt,
      formatVersion: version,
      originMessId: originMessId,
      messName: messName,
      menuRevision: menuRevision,
      previousRevision: prevRevision,
      exportedAtUtc: exportedAtUtc,
      currencyCode: currencyCode,
      timezone: timezone,
      categoryCount: bundle.categories.length,
      itemCount: bundle.items.length,
      priceCount: bundle.itemPrices.length,
      packageCount: bundle.packages.length,
      payloadChecksum: recomputedChecksum,
      creatorLabel: creatorLabel,
    );

    return ParsedMenuPackage(
      manifest: manifest,
      bundle: bundle,
      signatureStatus: signatureStatus,
      creatorFingerprint: fingerprint,
    );
  }

  SharedMenuExportBundle _validateAndBuildBundle({
    required Map<String, Object?> payloadMap,
    required String originMessId,
    required String messName,
    required int menuRevision,
    required String currencyCode,
    required String timezone,
    String? creatorLabel,
  }) {
    final description = payloadMap['description'] is String
        ? (payloadMap['description'] as String).trim()
        : '';
    final location = payloadMap['location'] is String
        ? (payloadMap['location'] as String).trim()
        : '';

    final rawCategories = _requireList(payloadMap['categories'], 'categories');
    final rawItems = _requireList(payloadMap['items'], 'items');
    final rawItemPrices = _requireList(payloadMap['item_prices'], 'item_prices');
    final rawPackages = _requireList(payloadMap['packages'] ?? const [], 'packages');
    final rawPkgComps = _requireList(
      payloadMap['package_components'] ?? const [],
      'package_components',
    );
    final rawPkgPrices = _requireList(
      payloadMap['package_prices'] ?? const [],
      'package_prices',
    );

    final catIds = <String>{};
    final categories = <SharedCategoryDto>[];
    for (final raw in rawCategories) {
      final m = _requireMap(raw, 'category');
      final id = _requireUuid(m['id'], 'category.id');
      if (!catIds.add(id)) {
        throw ImportValidationException('Duplicate category ID "$id".');
      }
      categories.add(
        SharedCategoryDto(
          id: id,
          name: _requireString(m['name'], 'category.name'),
          description: m['description'] is String ? m['description']! as String : '',
          displayOrder: _requireInt(m['display_order'] ?? 0, 'category.display_order'),
          isArchived: _requireBool(m['is_archived'] ?? false, 'category.is_archived'),
        ),
      );
    }

    final itemIds = <String>{};
    final items = <SharedMenuItemDto>[];
    for (final raw in rawItems) {
      final m = _requireMap(raw, 'item');
      final id = _requireUuid(m['id'], 'item.id');
      if (!itemIds.add(id)) {
        throw ImportValidationException('Duplicate menu item ID "$id".');
      }
      final catId = _requireUuid(m['category_id'], 'item.category_id');
      if (!catIds.contains(catId)) {
        throw ImportValidationException('Menu item "$id" references unknown category "$catId".');
      }
      items.add(
        SharedMenuItemDto(
          id: id,
          categoryId: catId,
          itemName: _requireString(m['item_name'], 'item.item_name'),
          description: m['description'] is String ? m['description']! as String : '',
          defaultUnit: _requireString(m['default_unit'], 'item.default_unit'),
          displayOrder: _requireInt(m['display_order'] ?? 0, 'item.display_order'),
          isActive: _requireBool(m['is_active'] ?? true, 'item.is_active'),
        ),
      );
    }

    final itemPriceIds = <String>{};
    final itemPrices = <SharedItemPriceDto>[];
    for (final raw in rawItemPrices) {
      final m = _requireMap(raw, 'item_price');
      final id = _requireUuid(m['id'], 'item_price.id');
      if (!itemPriceIds.add(id)) {
        throw ImportValidationException('Duplicate item price ID "$id".');
      }
      final itemId = _requireUuid(m['menu_item_id'], 'item_price.menu_item_id');
      if (!itemIds.contains(itemId)) {
        throw ImportValidationException('Price "$id" references unknown menu item "$itemId".');
      }
      final paise = _requireInt(
        m['price_in_paise'],
        'item_price.price_in_paise',
        min: 0,
        max: MoneyMath.maxSafePaise,
      );
      final fromUtc = _requireInt(m['effective_from_utc'], 'item_price.effective_from_utc', min: 0);
      final untilUtc = m['effective_until_utc'] == null
          ? null
          : _requireInt(m['effective_until_utc'], 'item_price.effective_until_utc', min: 0);
      if (untilUtc != null && untilUtc < fromUtc) {
        throw ImportValidationException('Invalid effective price period on "$id".');
      }
      itemPrices.add(
        SharedItemPriceDto(
          id: id,
          menuItemId: itemId,
          priceInPaise: paise,
          effectiveFromUtc: fromUtc,
          effectiveUntilUtc: untilUtc,
          priceRevision: _requireInt(m['price_revision'] ?? 1, 'item_price.price_revision', min: 1),
        ),
      );
    }

    final pkgIds = <String>{};
    final packages = <SharedPackageDto>[];
    for (final raw in rawPackages) {
      final m = _requireMap(raw, 'package');
      final id = _requireUuid(m['id'], 'package.id');
      if (!pkgIds.add(id)) {
        throw ImportValidationException('Duplicate package ID "$id".');
      }
      packages.add(
        SharedPackageDto(
          id: id,
          packageName: _requireString(m['package_name'], 'package.package_name'),
          description: m['description'] is String ? m['description']! as String : '',
          isActive: _requireBool(m['is_active'] ?? true, 'package.is_active'),
        ),
      );
    }

    final pkgCompIds = <String>{};
    final packageComponents = <SharedPackageComponentDto>[];
    for (final raw in rawPkgComps) {
      final m = _requireMap(raw, 'package_component');
      final id = _requireUuid(m['id'], 'package_component.id');
      if (!pkgCompIds.add(id)) {
        throw ImportValidationException('Duplicate package component ID "$id".');
      }
      final pkgId = _requireUuid(m['package_id'], 'package_component.package_id');
      final itemId = _requireUuid(m['menu_item_id'], 'package_component.menu_item_id');
      if (!pkgIds.contains(pkgId) || !itemIds.contains(itemId)) {
        throw ImportValidationException(
          'Package component "$id" references missing package or item.',
        );
      }
      packageComponents.add(
        SharedPackageComponentDto(
          id: id,
          packageId: pkgId,
          menuItemId: itemId,
          defaultQuantityMilli: _requireInt(
            m['default_quantity_milli'],
            'package_component.default_quantity_milli',
            min: 1,
            max: MoneyMath.maxSafeQuantityMilli,
          ),
          unitSnapshot: _requireString(m['unit_snapshot'], 'package_component.unit_snapshot'),
        ),
      );
    }

    final pkgPriceIds = <String>{};
    final packagePrices = <SharedPackagePriceDto>[];
    for (final raw in rawPkgPrices) {
      final m = _requireMap(raw, 'package_price');
      final id = _requireUuid(m['id'], 'package_price.id');
      if (!pkgPriceIds.add(id)) {
        throw ImportValidationException('Duplicate package price ID "$id".');
      }
      final pkgId = _requireUuid(m['package_id'], 'package_price.package_id');
      if (!pkgIds.contains(pkgId)) {
        throw ImportValidationException('Package price "$id" references unknown package "$pkgId".');
      }
      packagePrices.add(
        SharedPackagePriceDto(
          id: id,
          packageId: pkgId,
          priceInPaise: _requireInt(
            m['price_in_paise'],
            'package_price.price_in_paise',
            min: 0,
            max: MoneyMath.maxSafePaise,
          ),
          effectiveFromUtc: _requireInt(m['effective_from_utc'], 'package_price.effective_from_utc', min: 0),
          effectiveUntilUtc: m['effective_until_utc'] == null
              ? null
              : _requireInt(m['effective_until_utc'], 'package_price.effective_until_utc', min: 0),
          priceRevision: _requireInt(m['price_revision'] ?? 1, 'package_price.price_revision', min: 1),
        ),
      );
    }

    return SharedMenuExportBundle(
      originMessId: originMessId,
      messName: messName,
      description: description,
      location: location,
      currencyCode: currencyCode,
      timezone: timezone,
      menuRevision: menuRevision,
      creatorLabel: creatorLabel,
      categories: categories,
      items: items,
      itemPrices: itemPrices,
      packages: packages,
      packageComponents: packageComponents,
      packagePrices: packagePrices,
    );
  }

  Future<MenuImportPreview> buildImportPreview(ParsedMenuPackage parsed) async {
    final bundle = parsed.bundle;
    final existing = await _db.messDao.findByOriginMessId(bundle.originMessId);
    if (existing == null) {
      return MenuImportPreview(
        parsed: parsed,
        isUpdate: false,
        existingMess: null,
        canImport: true,
        priceChanges: const [],
        unchangedItemCount: 0,
        newItemNames: bundle.items.where((i) => i.isActive).map((i) => i.itemName).toList(),
        archivedItemNames: const [],
        newPackageNames:
            bundle.packages.where((p) => p.isActive).map((p) => p.packageName).toList(),
        archivedPackageNames: const [],
      );
    }

    if (!existing.isImported) {
      return MenuImportPreview(
        parsed: parsed,
        isUpdate: true,
        existingMess: existing,
        canImport: false,
        blockingReason:
            'This device is the primary author of "${existing.name}". You cannot import over your own authored mess.',
        priceChanges: const [],
        unchangedItemCount: 0,
        newItemNames: const [],
        archivedItemNames: const [],
        newPackageNames: const [],
        archivedPackageNames: const [],
      );
    }

    if (bundle.menuRevision < existing.sourceRevision) {
      return MenuImportPreview(
        parsed: parsed,
        isUpdate: true,
        existingMess: existing,
        canImport: false,
        blockingReason:
            'Imported revision (${bundle.menuRevision}) is older than installed revision (${existing.sourceRevision}). Downgrades are blocked.',
        priceChanges: const [],
        unchangedItemCount: 0,
        newItemNames: const [],
        archivedItemNames: const [],
        newPackageNames: const [],
        archivedPackageNames: const [],
      );
    }

    if (bundle.menuRevision == existing.sourceRevision) {
      return MenuImportPreview(
        parsed: parsed,
        isUpdate: true,
        existingMess: existing,
        canImport: false,
        blockingReason:
            'Revision ${bundle.menuRevision} of "${existing.name}" is already installed.',
        priceChanges: const [],
        unchangedItemCount: 0,
        newItemNames: const [],
        archivedItemNames: const [],
        newPackageNames: const [],
        archivedPackageNames: const [],
      );
    }

    // Compute exact diff against existing imported items & packages.
    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    final oldItems = await _db.menuDao.getMenuWithPrices(existing.id, includeArchived: true);
    final oldItemMap = {for (final e in oldItems) e.item.id: e};

    final priceChanges = <PriceChangeSummary>[];
    var unchanged = 0;
    final newItems = <String>[];
    final archivedItems = <String>[];

    final incomingPriceByItem = <String, SharedItemPriceDto>{};
    for (final p in bundle.itemPrices) {
      if (p.effectiveFromUtc <= nowMs &&
          (p.effectiveUntilUtc == null || p.effectiveUntilUtc! >= nowMs)) {
        final prev = incomingPriceByItem[p.menuItemId];
        if (prev == null || p.effectiveFromUtc > prev.effectiveFromUtc) {
          incomingPriceByItem[p.menuItemId] = p;
        }
      }
    }
    // Fallback to latest price record if all are future/past relative to nowMs
    for (final p in bundle.itemPrices) {
      incomingPriceByItem.putIfAbsent(p.menuItemId, () => p);
    }

    final incomingItemIds = <String>{};
    for (final item in bundle.items) {
      incomingItemIds.add(item.id);
      final old = oldItemMap[item.id];
      if (old == null) {
        if (item.isActive) newItems.add(item.itemName);
        continue;
      }
      if (!item.isActive && old.item.isActive) {
        archivedItems.add(item.itemName);
        continue;
      }
      final oldPaise = old.currentPrice?.priceInPaise;
      final newPaise = incomingPriceByItem[item.id]?.priceInPaise;
      if (oldPaise != null && newPaise != null && oldPaise != newPaise) {
        priceChanges.add(
          PriceChangeSummary(
            name: item.itemName,
            oldPricePaise: oldPaise,
            newPricePaise: newPaise,
            unit: item.defaultUnit,
          ),
        );
      } else {
        unchanged++;
      }
    }
    for (final old in oldItems) {
      if (!incomingItemIds.contains(old.item.id) && old.item.isActive) {
        archivedItems.add(old.item.itemName);
      }
    }

    final oldPkgs = await _db.mealPackageDao.getPackagesWithDetails(
      existing.id,
      includeArchived: true,
    );
    final oldPkgMap = {for (final p in oldPkgs) p.package.id: p};
    final newPkgs = <String>[];
    final archivedPkgs = <String>[];
    final incomingPkgIds = <String>{};
    for (final pkg in bundle.packages) {
      incomingPkgIds.add(pkg.id);
      final old = oldPkgMap[pkg.id];
      if (old == null) {
        if (pkg.isActive) newPkgs.add(pkg.packageName);
      } else if (!pkg.isActive && old.package.isActive) {
        archivedPkgs.add(pkg.packageName);
      }
    }
    for (final old in oldPkgs) {
      if (!incomingPkgIds.contains(old.package.id) && old.package.isActive) {
        archivedPkgs.add(old.package.packageName);
      }
    }

    return MenuImportPreview(
      parsed: parsed,
      isUpdate: true,
      existingMess: existing,
      canImport: true,
      priceChanges: priceChanges,
      unchangedItemCount: unchanged,
      newItemNames: newItems,
      archivedItemNames: archivedItems,
      newPackageNames: newPkgs,
      archivedPackageNames: archivedPkgs,
    );
  }

  Future<Mess> commitImport(ParsedMenuPackage parsed) {
    return _db.sharingDao.applyImportedMenu(
      bundle: parsed.bundle,
      payloadChecksum: parsed.manifest.payloadChecksum,
      creatorFingerprint: parsed.creatorFingerprint,
      signatureStatus: parsed.signatureStatus,
    );
  }

  Map<String, Object?> _bundleToPayloadMap(SharedMenuExportBundle bundle) => {
        'description': bundle.description,
        'location': bundle.location,
        'categories': bundle.categories
            .map(
              (c) => {
                'id': c.id,
                'name': c.name,
                'description': c.description,
                'display_order': c.displayOrder,
                'is_archived': c.isArchived,
              },
            )
            .toList(),
        'items': bundle.items
            .map(
              (i) => {
                'id': i.id,
                'category_id': i.categoryId,
                'item_name': i.itemName,
                'description': i.description,
                'default_unit': i.defaultUnit,
                'display_order': i.displayOrder,
                'is_active': i.isActive,
              },
            )
            .toList(),
        'item_prices': bundle.itemPrices
            .map(
              (p) => {
                'id': p.id,
                'menu_item_id': p.menuItemId,
                'price_in_paise': p.priceInPaise,
                'effective_from_utc': p.effectiveFromUtc,
                'effective_until_utc': p.effectiveUntilUtc,
                'price_revision': p.priceRevision,
              },
            )
            .toList(),
        'packages': bundle.packages
            .map(
              (p) => {
                'id': p.id,
                'package_name': p.packageName,
                'description': p.description,
                'is_active': p.isActive,
              },
            )
            .toList(),
        'package_components': bundle.packageComponents
            .map(
              (c) => {
                'id': c.id,
                'package_id': c.packageId,
                'menu_item_id': c.menuItemId,
                'default_quantity_milli': c.defaultQuantityMilli,
                'unit_snapshot': c.unitSnapshot,
              },
            )
            .toList(),
        'package_prices': bundle.packagePrices
            .map(
              (p) => {
                'id': p.id,
                'package_id': p.packageId,
                'price_in_paise': p.priceInPaise,
                'effective_from_utc': p.effectiveFromUtc,
                'effective_until_utc': p.effectiveUntilUtc,
                'price_revision': p.priceRevision,
              },
            )
            .toList(),
      };

  static String formatPriceDiff(PriceChangeSummary diff, String currencyCode) {
    final oldStr = CurrencyFormatter.formatPaise(diff.oldPricePaise, currencyCode: currencyCode);
    final newStr = CurrencyFormatter.formatPaise(diff.newPricePaise, currencyCode: currencyCode);
    return '${diff.name}: $oldStr → $newStr';
  }

  Map<String, Object?> _decodeJsonMap(String raw, String label) {
    try {
      final decoded = jsonDecode(raw);
      return _requireMap(decoded, label);
    } catch (e) {
      if (e is ImportValidationException) rethrow;
      throw ImportValidationException('Malformed JSON in $label.', cause: e);
    }
  }

  Map<String, Object?> _requireMap(Object? val, String label) {
    if (val is Map<String, dynamic>) return val;
    if (val is Map) {
      return val.map((k, v) => MapEntry(k.toString(), v));
    }
    throw ImportValidationException('Expected JSON object for $label.');
  }

  List<Object?> _requireList(Object? val, String label) {
    if (val is List) return val;
    throw ImportValidationException('Expected JSON array for $label.');
  }

  String _requireString(Object? val, String label) {
    if (val is String && val.trim().isNotEmpty) return val.trim();
    throw ImportValidationException('Missing or invalid string for $label.');
  }

  String _requireUuid(Object? val, String label) {
    final s = _requireString(val, label);
    if (!IdGenerator.isValidUuid(s)) {
      throw ImportValidationException('Invalid UUID for $label: "$s".');
    }
    return s;
  }

  int _requireInt(Object? val, String label, {int? min, int? max}) {
    if (val is! int) {
      throw ImportValidationException('Expected integer for $label.');
    }
    if (min != null && val < min) {
      throw ImportValidationException('$label cannot be less than $min.');
    }
    if (max != null && val > max) {
      throw ImportValidationException('$label exceeds allowed range.');
    }
    return val;
  }

  bool _requireBool(Object? val, String label) {
    if (val is bool) return val;
    throw ImportValidationException('Expected boolean for $label.');
  }
}
