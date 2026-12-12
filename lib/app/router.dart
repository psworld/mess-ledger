import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mess_ledger/features/analytics/presentation/analytics_screen.dart';
import 'package:mess_ledger/features/backup/presentation/backup_screen.dart';
import 'package:mess_ledger/features/consumption/presentation/consumption_entry_screen.dart';
import 'package:mess_ledger/features/history/presentation/history_screen.dart';
import 'package:mess_ledger/features/menu/presentation/menu_screen.dart';
import 'package:mess_ledger/features/messes/presentation/dashboard_screen.dart';
import 'package:mess_ledger/features/messes/presentation/mess_management_screen.dart';
import 'package:mess_ledger/features/reconciliation/presentation/budgets_screen.dart';
import 'package:mess_ledger/features/reconciliation/presentation/reconciliation_screen.dart';
import 'package:mess_ledger/features/settings/presentation/settings_screen.dart';
import 'package:mess_ledger/features/sharing/presentation/sharing_screen.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/dashboard',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            _MainShellScaffold(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard',
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/menu',
                builder: (context, state) => const MenuScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/consume',
                builder: (context, state) => const ConsumptionEntryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/history',
                builder: (context, state) => const HistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/analytics',
                builder: (context, state) => const AnalyticsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/messes',
        builder: (context, state) => const MessManagementScreen(),
      ),
      GoRoute(
        path: '/reconciliation',
        builder: (context, state) => const ReconciliationScreen(),
      ),
      GoRoute(
        path: '/budgets',
        builder: (context, state) => const BudgetsScreen(),
      ),
      GoRoute(
        path: '/sharing',
        builder: (context, state) => SharingScreen(
          initialMessId: state.extra as String?,
        ),
      ),
      GoRoute(
        path: '/backup',
        builder: (context, state) => const BackupScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}

class _MainShellScaffold extends StatelessWidget {
  const _MainShellScaffold({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          ScaffoldMessenger.maybeOf(context)?.clearSnackBars();
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu_outlined),
            selectedIcon: Icon(Icons.restaurant_menu),
            label: 'Menu',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle),
            label: 'Add',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Analytics',
          ),
        ],
      ),
    );
  }
}
