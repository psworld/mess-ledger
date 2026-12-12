import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mess_ledger/app/router.dart';
import 'package:mess_ledger/app/theme/app_theme.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/security/app_lock_service.dart';
import 'package:mess_ledger/core/security/signing_service.dart';
import 'package:mess_ledger/features/consumption/presentation/consumption_cart_controller.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MessLedgerApp extends StatefulWidget {
  const MessLedgerApp({
    super.key,
    required this.database,
    required this.sharedPreferences,
    this.enableAppLockGate = true,
  });

  final AppDatabase database;
  final SharedPreferences sharedPreferences;
  final bool enableAppLockGate;

  @override
  State<MessLedgerApp> createState() => _MessLedgerAppState();
}

class _MessLedgerAppState extends State<MessLedgerApp> {
  late final GoRouter _router;
  late final PreferencesService _prefsService;
  late final SigningService _signingService;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter();
    _prefsService = PreferencesService(widget.sharedPreferences);
    _signingService = SigningService(widget.sharedPreferences);
  }

  @override
  void dispose() {
    _router.dispose();
    _prefsService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AppDatabase>.value(value: widget.database),
        ChangeNotifierProvider<PreferencesService>.value(value: _prefsService),
        Provider<SigningService>.value(value: _signingService),
        ChangeNotifierProvider<MessController>(
          create: (_) => MessController(
            database: widget.database,
            preferences: _prefsService,
          ),
        ),
        ChangeNotifierProvider<ConsumptionCartController>(
          create: (_) => ConsumptionCartController(),
        ),
      ],
      child: Builder(
        builder: (context) {
          final themeMode = context.watch<PreferencesService>().themeMode;
          return MaterialApp.router(
            title: 'Mess Ledger',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: themeMode,
            routerConfig: _router,
            builder: (context, child) {
              if (!widget.enableAppLockGate) {
                return child ?? const SizedBox.shrink();
              }
              return AppLockGate(child: child ?? const SizedBox.shrink());
            },
          );
        },
      ),
    );
  }
}
