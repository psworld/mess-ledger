import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/app/app.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/sample_menu_seeder.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  TimezoneHelper.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final database = AppDatabase();
  await SampleMenuSeeder.seedOnFirstLaunchIfNeeded(
    database: database,
    sharedPreferences: prefs,
  );

  runApp(
    MessLedgerApp(
      database: database,
      sharedPreferences: prefs,
    ),
  );
}
