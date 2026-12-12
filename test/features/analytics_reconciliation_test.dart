import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/database/daos/meal_package_dao.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/features/analytics/domain/analytics_service.dart';

void main() {
  late AppDatabase db;

  setUpAll(() {
    TimezoneHelper.ensureInitialized();
  });

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('analytics computes item, category, package, and zero-vs-missing days accurately',
      () async {
    final mess = await db.messDao.createMess(name: 'IGMC Main Mess');
    final breakfast = await db.menuDao.createCategory(messId: mess.id, name: 'Breakfast');
    final lunch = await db.menuDao.createCategory(messId: mess.id, name: 'Lunch');

    final tea = await db.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: breakfast.id,
      itemName: 'Tea',
      defaultUnit: 'cup',
      initialPriceInPaise: 1000,
      effectiveFromUtc: DateTime.utc(2026, 11, 1).millisecondsSinceEpoch,
    );
    final dal = await db.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: lunch.id,
      itemName: 'Dal',
      defaultUnit: 'bowl',
      initialPriceInPaise: 2000,
      effectiveFromUtc: DateTime.utc(2026, 11, 1).millisecondsSinceEpoch,
    );
    final pkg = await db.mealPackageDao.createPackage(
      messId: mess.id,
      packageName: 'Standard Lunch',
      priceInPaise: 5000,
      effectiveFromUtc: DateTime.utc(2026, 11, 1).millisecondsSinceEpoch,
      components: [
        PackageComponentInput(
          menuItemId: dal.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'bowl',
        ),
      ],
    );

    // Nov expenditure: ₹20
    await db.consumptionDao.recordBatchConsumption(
      messId: mess.id,
      consumedAtUtc: DateTime.utc(2026, 11, 15, 7, 0).millisecondsSinceEpoch,
      batchIdempotencyKey: 'nov-1',
      items: [IndividualConsumptionInput(menuItemId: dal.id, quantityMilli: 1000)],
    );

    // Dec 5 expenditure: 2x Tea = ₹20; Dec 6: Standard Lunch package = ₹50; Dec 10: ₹0 manual item
    await db.consumptionDao.recordBatchConsumption(
      messId: mess.id,
      consumedAtUtc: DateTime.utc(2026, 12, 5, 4, 0).millisecondsSinceEpoch,
      batchIdempotencyKey: 'dec-5',
      items: [IndividualConsumptionInput(menuItemId: tea.id, quantityMilli: 2000)],
    );
    await db.consumptionDao.recordBatchConsumption(
      messId: mess.id,
      consumedAtUtc: DateTime.utc(2026, 12, 6, 7, 0).millisecondsSinceEpoch,
      batchIdempotencyKey: 'dec-6',
      packages: [PackageConsumptionInput(packageId: pkg.id, quantityMilli: 1000)],
    );
    await db.consumptionDao.recordBatchConsumption(
      messId: mess.id,
      consumedAtUtc: DateTime.utc(2026, 12, 10, 7, 0).millisecondsSinceEpoch,
      batchIdempotencyKey: 'dec-10',
      items: [
        IndividualConsumptionInput(
          menuItemId: tea.id,
          quantityMilli: 1000,
          manualUnitPricePaise: 0,
        ),
      ],
    );

    final tz = mess.timezone;
    final report = await AnalyticsService(db).generateReport(
      messId: mess.id,
      startUtcMs: TimezoneHelper.startOfMonthUtcMs(2026, 12, tz),
      endUtcMs: TimezoneHelper.endOfMonthUtcMs(2026, 12, tz),
      prevStartUtcMs: TimezoneHelper.startOfMonthUtcMs(2026, 11, tz),
      prevEndUtcMs: TimezoneHelper.endOfMonthUtcMs(2026, 11, tz),
      timezone: tz,
      referenceYear: 2026,
      referenceMonth: 12,
    );

    expect(report.totalPaise, 7000);
    expect(report.entryCount, 3);
    expect(report.recordedDayCount, 3);
    expect(report.daysWithZeroExpenditure, 1);
    expect(report.daysWithoutRecords, 28); // 31 days in Dec - 3 recorded days
    expect(report.packageExpenditurePaise, 5000);
    expect(report.individualExpenditurePaise, 2000);
    expect(report.previousPeriodTotalPaise, 2000);
    expect(report.changePercent, 250); // +250% (20 -> 70)
    expect(report.highestDayPaise, 5000);
    expect(report.lowestDayPaise, 0);
  });

  test('reconciliation isolates messes and separates payments from expenditure', () async {
    final messA = await db.messDao.createMess(name: 'Main Mess');
    final messB = await db.messDao.createMess(name: 'Bhabha Mess');

    final catA = await db.menuDao.createCategory(messId: messA.id, name: 'Lunch');
    final catB = await db.menuDao.createCategory(messId: messB.id, name: 'Lunch');

    final start = TimezoneHelper.startOfMonthUtcMs(2026, 12, 'Asia/Kolkata');
    final end = TimezoneHelper.endOfMonthUtcMs(2026, 12, 'Asia/Kolkata');

    final riceA = await db.menuDao.createMenuItem(
      messId: messA.id,
      categoryId: catA.id,
      itemName: 'Rice',
      defaultUnit: 'plate',
      initialPriceInPaise: 285000,
      effectiveFromUtc: start,
    );
    final dalB = await db.menuDao.createMenuItem(
      messId: messB.id,
      categoryId: catB.id,
      itemName: 'Dal',
      defaultUnit: 'bowl',
      initialPriceInPaise: 142000,
      effectiveFromUtc: start,
    );

    await db.consumptionDao.recordBatchConsumption(
      messId: messA.id,
      consumedAtUtc: start + 3600000,
      batchIdempotencyKey: 'a-1',
      items: [IndividualConsumptionInput(menuItemId: riceA.id, quantityMilli: 1000)],
    );
    await db.consumptionDao.recordBatchConsumption(
      messId: messB.id,
      consumedAtUtc: start + 3600000,
      batchIdempotencyKey: 'b-1',
      items: [IndividualConsumptionInput(menuItemId: dalB.id, quantityMilli: 1000)],
    );

    final reconA = await db.reconciliationDao.createReconciliation(
      messId: messA.id,
      billingPeriodStartUtc: start,
      billingPeriodEndUtc: end,
      reportedAmountPaise: 320000,
      billDateUtc: end,
    );
    expect(reconA.recordedConsumptionAmountPaise, 285000);
    expect(reconA.differencePaise, 35000);

    // Cannot link payment for Mess B to Mess A's reconciliation!
    await expectLater(
      db.reconciliationDao.recordPayment(
        messId: messB.id,
        reconciliationId: reconA.id,
        amountPaise: 100000,
        paidAtUtc: end,
        paymentMethod: 'UPI',
      ),
      throwsA(isA<ValidationException>()),
    );

    await db.reconciliationDao.recordPayment(
      messId: messA.id,
      reconciliationId: reconA.id,
      amountPaise: 200000,
      paidAtUtc: end,
      paymentMethod: 'UPI',
    );
    final recons = await db.reconciliationDao.getReconciliationsForMess(messA.id);
    expect(recons.single.totalPaidPaise, 200000);
    expect(recons.single.outstandingPaise, 120000);

    // Budget evaluation uses consumption expenditure (285000), NOT payment (200000).
    final budget = await db.budgetDao.upsertBudget(
      scopeType: BudgetScopeType.mess,
      messId: messA.id,
      monthlyLimitPaise: 400000,
    );
    final util = await db.budgetDao.evaluateBudget(
      budget: budget,
      monthStartUtcMs: start,
      monthEndUtcMs: end,
    );
    expect(util.spentPaise, 285000);
    expect(util.remainingPaise, 115000);
  });
}
