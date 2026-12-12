import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/database/daos/meal_package_dao.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/security/signing_service.dart';
import 'package:mess_ledger/core/sharing/menu_sharing_service.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase creatorDb;
  late AppDatabase recipientDb;
  late MenuSharingService creatorSharing;
  late MenuSharingService recipientSharing;

  setUpAll(() {
    TimezoneHelper.ensureInitialized();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefsA = await SharedPreferences.getInstance();
    final prefsB = await SharedPreferences.getInstance();
    creatorDb = AppDatabase.forTesting(NativeDatabase.memory());
    recipientDb = AppDatabase.forTesting(NativeDatabase.memory());
    creatorSharing = MenuSharingService(creatorDb, SigningService(prefsA));
    recipientSharing = MenuSharingService(recipientDb, SigningService(prefsB));
  });

  tearDown(() async {
    await creatorDb.close();
    await recipientDb.close();
  });

  test('exports .messmenu without personal consumption, supports rev 1 -> rev 2 update, preserves historical prices & clones cleanly',
      () async {
    final mess = await creatorDb.messDao.createMess(
      name: 'Bhabha Hostel Mess',
      creatorLabel: 'Mess Secretary',
    );
    final lunch = await creatorDb.menuDao.createCategory(messId: mess.id, name: 'Lunch');

    final t0 = DateTime.utc(2026, 11, 1).millisecondsSinceEpoch;
    final dal = await creatorDb.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: lunch.id,
      itemName: 'Dal',
      defaultUnit: 'bowl',
      initialPriceInPaise: 2000,
      effectiveFromUtc: t0,
    );
    final rice = await creatorDb.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: lunch.id,
      itemName: 'Rice',
      defaultUnit: 'plate',
      initialPriceInPaise: 2500,
      effectiveFromUtc: t0,
    );
    await creatorDb.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: lunch.id,
      itemName: 'Curd',
      defaultUnit: 'bowl',
      initialPriceInPaise: 1500,
      effectiveFromUtc: t0,
    );
    final oldThali = await creatorDb.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: lunch.id,
      itemName: 'Old special thali',
      defaultUnit: 'plate',
      initialPriceInPaise: 7000,
      effectiveFromUtc: t0,
    );
    await creatorDb.mealPackageDao.createPackage(
      messId: mess.id,
      packageName: 'Standard Lunch',
      priceInPaise: 5000,
      effectiveFromUtc: t0,
      components: [
        PackageComponentInput(
          menuItemId: rice.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'plate',
        ),
        PackageComponentInput(
          menuItemId: dal.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'bowl',
        ),
      ],
    );

    // Creator records a personal transaction with a distinct secret note; must NEVER leak!
    await creatorDb.consumptionDao.recordBatchConsumption(
      messId: mess.id,
      consumedAtUtc: t0 + 3600000,
      batchIdempotencyKey: 'creator-private-tx',
      batchNotes: 'SECRET_PRIVATE_NOTE',
      items: [IndividualConsumptionInput(menuItemId: dal.id, quantityMilli: 1000)],
    );

    final rev1Bytes = await creatorSharing.exportMessMenuBytes(mess.id);
    final archive = ZipDecoder().decodeBytes(rev1Bytes);
    final payloadText = utf8.decode(
      archive.files.firstWhere((f) => f.name == 'menu_payload.json').content,
    );
    expect(payloadText.contains('SECRET_PRIVATE_NOTE'), isFalse);
    expect(payloadText.contains('consumption_transactions'), isFalse);

    // Recipient imports Revision 1.
    final parsedRev1 = await recipientSharing.parseUntrustedInputBytes(rev1Bytes);
    expect(parsedRev1.signatureStatus, SignatureVerificationStatus.verified);
    final preview1 = await recipientSharing.buildImportPreview(parsedRev1);
    expect(preview1.canImport, isTrue);
    expect(preview1.isUpdate, isFalse);

    final importedMess1 = await recipientSharing.commitImport(parsedRev1);
    expect(importedMess1.isImported, isTrue);
    final rev1Num = importedMess1.sourceRevision;

    // Recipient cannot edit an imported menu directly.
    await expectLater(
      recipientDb.menuDao.createCategory(messId: importedMess1.id, name: 'Hacked'),
      throwsA(isA<ValidationException>()),
    );

    // Recipient records consumption at Revision 1 (Dal ₹20).
    final consumeRev1Time = DateTime.utc(2026, 12, 1, 12, 0).millisecondsSinceEpoch;
    await recipientDb.consumptionDao.recordBatchConsumption(
      messId: importedMess1.id,
      consumedAtUtc: consumeRev1Time,
      batchIdempotencyKey: 'recipient-dec1',
      items: [IndividualConsumptionInput(menuItemId: dal.id, quantityMilli: 1000)],
    );

    // Duplicate import of same revision is blocked.
    final dupPreview = await recipientSharing.buildImportPreview(parsedRev1);
    expect(dupPreview.canImport, isFalse);

    // Creator updates Dal ₹20 -> ₹25, Rice ₹25 -> ₹30, adds Paneer, archives Old special thali.
    final tRev2 = DateTime.utc(2026, 12, 10).millisecondsSinceEpoch;
    await creatorDb.menuDao.updateItemPrice(
      menuItemId: dal.id,
      newPriceInPaise: 2500,
      effectiveFromUtc: tRev2,
    );
    await creatorDb.menuDao.updateItemPrice(
      menuItemId: rice.id,
      newPriceInPaise: 3000,
      effectiveFromUtc: tRev2,
    );
    await creatorDb.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: lunch.id,
      itemName: 'Paneer',
      defaultUnit: 'plate',
      initialPriceInPaise: 6000,
      effectiveFromUtc: tRev2,
    );
    await creatorDb.menuDao.setMenuItemActive(oldThali.id, false);

    final rev2Bytes = await creatorSharing.exportMessMenuBytes(mess.id);
    final parsedRev2 = await recipientSharing.parseUntrustedInputBytes(rev2Bytes);
    final preview2 = await recipientSharing.buildImportPreview(parsedRev2);

    expect(preview2.canImport, isTrue);
    expect(preview2.isUpdate, isTrue);
    expect(preview2.priceChanges.length, 2);
    expect(preview2.newItemNames, contains('Paneer'));
    expect(preview2.archivedItemNames, contains('Old special thali'));
    expect(preview2.unchangedItemCount, greaterThanOrEqualTo(1)); // Curd

    final updatedMess = await recipientSharing.commitImport(parsedRev2);
    expect(updatedMess.sourceRevision, greaterThan(rev1Num));

    // Historical consumption on Dec 1 still equals ₹20 (2000 paise)!
    final dec1Summary = await recipientDb.consumptionDao.getActiveSummary(
      messId: updatedMess.id,
      startUtcMs: consumeRev1Time - 1000,
      endUtcMs: consumeRev1Time + 1000,
    );
    expect(dec1Summary.totalPaise, 2000);

    // Trying to downgrade back to Revision 1 is blocked.
    final downgradePreview = await recipientSharing.buildImportPreview(parsedRev1);
    expect(downgradePreview.canImport, isFalse);

    // Clone as My Own Mess creates independent editable mess without touching imported original.
    final cloned = await recipientDb.sharingDao.cloneMessAsOwn(
      sourceMessId: updatedMess.id,
      newName: 'My Customized Bhabha Menu',
    );
    expect(cloned.isImported, isFalse);
    final clonedCat = await recipientDb.menuDao.createCategory(
      messId: cloned.id,
      name: 'Late Night',
    );
    expect(clonedCat.name, 'Late Night');
  });

  test('QR sharing works for small menus and enforces capacity limit for large menus',
      () async {
    final smallMess = await creatorDb.messDao.createMess(name: 'Small Mess');
    final cat = await creatorDb.menuDao.createCategory(messId: smallMess.id, name: 'Breakfast');
    await creatorDb.menuDao.createMenuItem(
      messId: smallMess.id,
      categoryId: cat.id,
      itemName: 'Tea',
      defaultUnit: 'cup',
      initialPriceInPaise: 1000,
    );

    final qrPayload = await creatorSharing.tryExportQrPayload(smallMess.id);
    expect(qrPayload, isNotNull);
    expect(qrPayload!.startsWith('MLM1:'), isTrue);

    final parsedFromQr = await recipientSharing.parseQrString(qrPayload);
    expect(parsedFromQr.bundle.messName, 'Small Mess');

    // Add 40 items so QR capacity is exceeded and returns null.
    for (var i = 0; i < 40; i++) {
      await creatorDb.menuDao.createMenuItem(
        messId: smallMess.id,
        categoryId: cat.id,
        itemName: 'Special Hostel Dish Number $i',
        defaultUnit: 'plate',
        initialPriceInPaise: 2500 + i * 100,
      );
    }
    final oversizedQr = await creatorSharing.tryExportQrPayload(smallMess.id);
    expect(oversizedQr, isNull);
  });

  test('rejects malformed, tampered, negative-price, and path-traversal payloads', () async {
    final mess = await creatorDb.messDao.createMess(name: 'Security Mess');
    final cat = await creatorDb.menuDao.createCategory(messId: mess.id, name: 'Main');
    await creatorDb.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: cat.id,
      itemName: 'Dal',
      defaultUnit: 'bowl',
      initialPriceInPaise: 2000,
    );

    // 1. Malformed bytes
    await expectLater(
      recipientSharing.parseUntrustedInputBytes(Uint8List.fromList(utf8.encode('not a zip'))),
      throwsA(isA<ImportValidationException>()),
    );

    // 2. Path traversal entry inside ZIP
    final traversalArchive = Archive()
      ..addFile(ArchiveFile('../evil.txt', 4, utf8.encode('evil')));
    final traversalBytes = Uint8List.fromList(ZipEncoder().encode(traversalArchive));
    await expectLater(
      recipientSharing.parseUntrustedInputBytes(traversalBytes),
      throwsA(isA<ImportValidationException>()),
    );

    // 3. Tampered payload / signature mismatch
    final jsonStr = await creatorSharing.exportJsonBundleString(mess.id);
    final tamperedJson = jsonStr.replaceAll('"price_in_paise":2000', '"price_in_paise":100');
    await expectLater(
      recipientSharing.parseJsonBundleString(tamperedJson),
      throwsA(isA<ImportValidationException>()),
    );

    // 4. Negative price in JSON bundle
    final rawMap = jsonDecode(jsonStr) as Map<String, dynamic>;
    final prices = (rawMap['menu_payload'] as Map<String, dynamic>)['item_prices'] as List;
    (prices.first as Map<String, dynamic>)['price_in_paise'] = -500;
    await expectLater(
      recipientSharing.parseJsonBundleString(jsonEncode(rawMap)),
      throwsA(isA<ImportValidationException>()),
    );
  });
}
