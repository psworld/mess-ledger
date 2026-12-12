import 'package:drift/drift.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/tables.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/utilities/id_generator.dart';

part 'reconciliation_dao.g.dart';

class ReconciliationWithPayments {
  const ReconciliationWithPayments({
    required this.reconciliation,
    required this.payments,
    required this.totalPaidPaise,
    required this.outstandingPaise,
  });

  final BillReconciliation reconciliation;
  final List<BillPayment> payments;
  final int totalPaidPaise;
  final int outstandingPaise;
}

@DriftAccessor(tables: [Messes, BillReconciliations, BillPayments, ConsumptionTransactions])
class ReconciliationDao extends DatabaseAccessor<AppDatabase>
    with _$ReconciliationDaoMixin {
  ReconciliationDao(super.db);

  Future<BillReconciliation> createReconciliation({
    required String messId,
    required int billingPeriodStartUtc,
    required int billingPeriodEndUtc,
    required int reportedAmountPaise,
    required int billDateUtc,
    String notes = '',
  }) async {
    if (billingPeriodEndUtc < billingPeriodStartUtc) {
      throw const ValidationException('Billing period end must be on or after start date.');
    }
    if (reportedAmountPaise < 0) {
      throw const ValidationException('Mess bill amount cannot be negative.');
    }
    final mess = await db.messDao.getMessById(messId);
    if (mess == null) {
      throw const ValidationException('Selected mess not found.');
    }

    // Strictly aggregate ONLY active consumption belonging to THIS messId.
    final recorded = await db.consumptionDao.getActiveSummary(
      messId: messId,
      startUtcMs: billingPeriodStartUtc,
      endUtcMs: billingPeriodEndUtc,
    );
    final difference = reportedAmountPaise - recorded.totalPaise;
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = IdGenerator.newId();

    return transaction(() async {
      await into(billReconciliations).insert(
        BillReconciliationsCompanion.insert(
          id: id,
          messId: messId,
          billingPeriodStartUtc: billingPeriodStartUtc,
          billingPeriodEndUtc: billingPeriodEndUtc,
          reportedAmountPaise: reportedAmountPaise,
          recordedConsumptionAmountPaise: recorded.totalPaise,
          differencePaise: difference,
          notes: Value(notes.trim()),
          billDateUtc: billDateUtc,
          createdAtUtc: now,
          updatedAtUtc: now,
        ),
      );
      await db.auditDao.recordEvent(
        entityType: 'bill_reconciliation',
        entityId: id,
        actionType: 'CREATE',
        newValue: {
          'mess_id': messId,
          'reported_amount_paise': reportedAmountPaise,
          'recorded_consumption_amount_paise': recorded.totalPaise,
          'difference_paise': difference,
        },
        performedAtUtc: now,
      );
      return (select(billReconciliations)..where((t) => t.id.equals(id))).getSingle();
    });
  }

  /// Recomputes recorded consumption & difference from current local transactions of the SAME mess.
  Future<void> refreshRecordedAmount(String reconciliationId) async {
    final existing = await (select(billReconciliations)
          ..where((t) => t.id.equals(reconciliationId)))
        .getSingleOrNull();
    if (existing == null) return;
    final recorded = await db.consumptionDao.getActiveSummary(
      messId: existing.messId,
      startUtcMs: existing.billingPeriodStartUtc,
      endUtcMs: existing.billingPeriodEndUtc,
    );
    final diff = existing.reportedAmountPaise - recorded.totalPaise;
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (update(billReconciliations)..where((t) => t.id.equals(reconciliationId))).write(
      BillReconciliationsCompanion(
        recordedConsumptionAmountPaise: Value(recorded.totalPaise),
        differencePaise: Value(diff),
        updatedAtUtc: Value(now),
      ),
    );
  }

  Future<BillPayment> recordPayment({
    required String messId,
    String? reconciliationId,
    required int amountPaise,
    required int paidAtUtc,
    required String paymentMethod,
    String referenceNote = '',
  }) async {
    if (amountPaise <= 0) {
      throw const ValidationException('Payment amount must be greater than zero.');
    }
    if (reconciliationId != null) {
      final recon = await (select(billReconciliations)
            ..where((t) => t.id.equals(reconciliationId)))
          .getSingleOrNull();
      if (recon == null || recon.messId != messId) {
        throw const ValidationException(
          'Payment cannot be linked to a bill belonging to another mess.',
        );
      }
    }

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = IdGenerator.newId();
    return transaction(() async {
      await into(billPayments).insert(
        BillPaymentsCompanion.insert(
          id: id,
          messId: messId,
          reconciliationId: Value(reconciliationId),
          amountPaise: amountPaise,
          paidAtUtc: paidAtUtc,
          paymentMethod: Value(paymentMethod.trim().isEmpty ? 'Cash' : paymentMethod.trim()),
          referenceNote: Value(referenceNote.trim()),
          createdAtUtc: now,
        ),
      );
      await db.auditDao.recordEvent(
        entityType: 'bill_payment',
        entityId: id,
        actionType: 'CREATE',
        newValue: {
          'mess_id': messId,
          'reconciliation_id': reconciliationId,
          'amount_paise': amountPaise,
          'payment_method': paymentMethod,
        },
        performedAtUtc: now,
      );
      return (select(billPayments)..where((t) => t.id.equals(id))).getSingle();
    });
  }

  Future<List<ReconciliationWithPayments>> getReconciliationsForMess(String messId) async {
    final bills = await (select(billReconciliations)
          ..where((t) => t.messId.equals(messId))
          ..orderBy([(t) => OrderingTerm(expression: t.billDateUtc, mode: OrderingMode.desc)]))
        .get();
    final payments = await (select(billPayments)
          ..where((t) => t.messId.equals(messId))
          ..orderBy([(t) => OrderingTerm(expression: t.paidAtUtc, mode: OrderingMode.desc)]))
        .get();

    return bills.map((bill) {
      final linked = payments.where((p) => p.reconciliationId == bill.id).toList();
      final totalPaid = linked.fold<int>(0, (sum, p) => sum + p.amountPaise);
      final outstanding = bill.reportedAmountPaise - totalPaid;
      return ReconciliationWithPayments(
        reconciliation: bill,
        payments: linked,
        totalPaidPaise: totalPaid,
        outstandingPaise: outstanding,
      );
    }).toList();
  }

  Future<List<BillPayment>> getUnlinkedPayments(String messId) {
    return (select(billPayments)
          ..where((t) => t.messId.equals(messId) & t.reconciliationId.isNull())
          ..orderBy([(t) => OrderingTerm(expression: t.paidAtUtc, mode: OrderingMode.desc)]))
        .get();
  }
}
