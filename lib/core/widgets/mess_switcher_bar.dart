import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:provider/provider.dart';

/// Prominent horizontal mess switcher: [ All Messes ] [ Main Mess ] [ Bhabha Hostel ] [ + ]
class MessSwitcherBar extends StatelessWidget {
  const MessSwitcherBar({
    super.key,
    this.includeAllOption = true,
    this.onAddMess,
  });

  final bool includeAllOption;
  final VoidCallback? onAddMess;

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MessController>();
    final messes = controller.activeMesses;
    final selectedId = controller.selectedMessId;
    final theme = Theme.of(context);

    return SizedBox(
      height: 52,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        children: [
          if (includeAllOption && messes.length > 1)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: const Text('All Messes'),
                selected: selectedId == null,
                onSelected: (_) => controller.selectMess(null),
              ),
            ),
          for (final mess in messes)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                avatar: mess.isImported
                    ? Icon(
                        Icons.download_done_rounded,
                        size: 16,
                        color: selectedId == mess.id
                            ? theme.colorScheme.onSecondaryContainer
                            : theme.colorScheme.primary,
                      )
                    : null,
                label: Text(mess.name),
                selected: selectedId == mess.id,
                onSelected: (_) => controller.selectMess(mess.id),
              ),
            ),
          if (onAddMess != null)
            ActionChip(
              avatar: const Icon(Icons.add, size: 18),
              label: const Text('New Mess'),
              onPressed: onAddMess,
            ),
        ],
      ),
    );
  }
}
