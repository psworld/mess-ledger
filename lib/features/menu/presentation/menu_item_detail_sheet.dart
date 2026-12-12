import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/menu_dao.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/currency_text.dart';
import 'package:mess_ledger/features/consumption/presentation/consumption_cart_controller.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:provider/provider.dart';

Future<void> showMenuItemDetailSheet(
  BuildContext context, {
  required Mess mess,
  required MenuItemWithPrice entry,
  required VoidCallback onEditItem,
  required VoidCallback onUpdatePrice,
  required VoidCallback onToggleArchive,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _MenuItemDetailSheet(
      mess: mess,
      entry: entry,
      onEditItem: onEditItem,
      onUpdatePrice: onUpdatePrice,
      onToggleArchive: onToggleArchive,
    ),
  );
}

class _MenuItemDetailSheet extends StatelessWidget {
  const _MenuItemDetailSheet({
    required this.mess,
    required this.entry,
    required this.onEditItem,
    required this.onUpdatePrice,
    required this.onToggleArchive,
  });

  final Mess mess;
  final MenuItemWithPrice entry;
  final VoidCallback onEditItem;
  final VoidCallback onUpdatePrice;
  final VoidCallback onToggleArchive;

  @override
  Widget build(BuildContext context) {
    final db = context.read<AppDatabase>();
    final prefs = context.watch<PreferencesService>();
    final theme = Theme.of(context);
    final updatedText = TimezoneHelper.formatDateTime(
      entry.item.updatedAtUtc,
      mess.timezone,
      datePattern: prefs.dateFormat,
      use24Hour: prefs.use24Hour,
    );

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.65,
      minChildSize: 0.45,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return ListView(
          controller: scrollController,
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.item.itemName,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${entry.category.name} • per ${entry.item.defaultUnit}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (entry.currentPrice != null)
                  CurrencyText(
                    entry.currentPrice!.priceInPaise,
                    currencyCode: mess.currencyCode,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
            if (entry.item.description.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(entry.item.description),
            ],
            const SizedBox(height: 8),
            Text(
              'Last updated: $updatedText',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: entry.item.isActive
                        ? () {
                            ScaffoldMessenger.maybeOf(context)?.clearSnackBars();
                            context.read<ConsumptionCartController>().addItem(entry);
                            Navigator.of(context).pop();
                            context.read<MessController>().selectMess(mess.id);
                            context.go('/consume');
                          }
                        : null,
                    icon: const Icon(Icons.add_shopping_cart_outlined),
                    label: const Text('Add to Consumption'),
                  ),
                ),
              ],
            ),
            if (!mess.isImported) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      onUpdatePrice();
                    },
                    icon: const Icon(Icons.currency_rupee, size: 18),
                    label: const Text('Update Price'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      onEditItem();
                    },
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text('Edit Item'),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      onToggleArchive();
                    },
                    icon: Icon(
                      entry.item.isActive ? Icons.archive_outlined : Icons.unarchive_outlined,
                      size: 18,
                    ),
                    label: Text(entry.item.isActive ? 'Archive' : 'Restore'),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 20),
            Text(
              'Price History',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            FutureBuilder<List<MenuItemPriceHistoryData>>(
              future: db.menuDao.getItemPriceHistory(entry.item.id),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final history = snapshot.data!;
                if (history.isEmpty) {
                  return const Text('No price records found.');
                }
                final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
                return Card(
                  child: Column(
                    children: [
                      for (var i = 0; i < history.length; i++) ...[
                        if (i > 0) const Divider(height: 1),
                        _PriceHistoryRow(
                          record: history[i],
                          currencyCode: mess.currencyCode,
                          timezone: mess.timezone,
                          datePattern: prefs.dateFormat,
                          isCurrent: history[i].id == entry.currentPrice?.id,
                          isFuture: history[i].effectiveFromUtc > nowMs,
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _PriceHistoryRow extends StatelessWidget {
  const _PriceHistoryRow({
    required this.record,
    required this.currencyCode,
    required this.timezone,
    required this.datePattern,
    required this.isCurrent,
    required this.isFuture,
  });

  final MenuItemPriceHistoryData record;
  final String currencyCode;
  final String timezone;
  final String datePattern;
  final bool isCurrent;
  final bool isFuture;

  @override
  Widget build(BuildContext context) {
    final fromStr = TimezoneHelper.formatDate(
      record.effectiveFromUtc,
      timezone,
      pattern: datePattern,
    );
    final untilStr = record.effectiveUntilUtc == null
        ? 'Present'
        : TimezoneHelper.formatDate(
            record.effectiveUntilUtc!,
            timezone,
            pattern: datePattern,
          );
    final statusLabel = isCurrent
        ? 'Current'
        : (isFuture ? 'Scheduled' : 'Historical');

    return ListTile(
      dense: true,
      title: CurrencyText(
        record.priceInPaise,
        currencyCode: currencyCode,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: Text('$fromStr → $untilStr (Rev ${record.priceRevision})'),
      trailing: Chip(
        label: Text(statusLabel),
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}
