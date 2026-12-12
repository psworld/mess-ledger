import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';

/// Manages the list of messes and the globally active mess selection.
/// When [selectedMessId] is null, Dashboard/History/Analytics show consolidated "All Messes".
class MessController extends ChangeNotifier {
  MessController({
    required AppDatabase database,
    required PreferencesService preferences,
  })  : _db = database,
        _prefs = preferences {
    _selectedMessId = _prefs.activeMessId ?? _prefs.defaultMessId;
    _subscription = _db.messDao.watchMesses(includeArchived: true).listen(_onMessesChanged);
  }

  final AppDatabase _db;
  final PreferencesService _prefs;
  late final StreamSubscription<List<Mess>> _subscription;

  List<Mess> _allMesses = [];
  String? _selectedMessId;
  int _dataVersion = 0;

  List<Mess> get activeMesses => _allMesses.where((m) => !m.isArchived).toList();
  List<Mess> get archivedMesses => _allMesses.where((m) => m.isArchived).toList();
  List<Mess> get allMesses => List.unmodifiable(_allMesses);

  String? get selectedMessId => _selectedMessId;

  Mess? get selectedMess {
    if (_selectedMessId == null) return null;
    for (final m in activeMesses) {
      if (m.id == _selectedMessId) return m;
    }
    return null;
  }

  /// Monotonically incremented whenever transactions, menus, or messes change
  /// so dependent screens refresh deterministically.
  int get dataVersion => _dataVersion;

  void notifyDataChanged() {
    _dataVersion++;
    notifyListeners();
  }

  Future<void> refreshNow() async {
    _allMesses = await _db.messDao.getAllMesses(includeArchived: true);
    _reconcileSelection();
    _dataVersion++;
    notifyListeners();
  }

  void _onMessesChanged(List<Mess> rows) {
    _allMesses = rows;
    _reconcileSelection();
    _dataVersion++;
    notifyListeners();
  }

  void _reconcileSelection() {
    final active = activeMesses;
    if (active.isEmpty) {
      _selectedMessId = null;
      return;
    }
    if (_selectedMessId != null && !active.any((m) => m.id == _selectedMessId)) {
      _selectedMessId = active.first.id;
    }
  }

  Future<void> selectMess(String? messId) async {
    _selectedMessId = messId;
    await _prefs.setActiveMessId(messId);
    notifyListeners();
  }

  Future<Mess> createMess({
    required String name,
    String description = '',
    String location = '',
    String? currencyCode,
    String? timezone,
    String notes = '',
    String? creatorLabel,
  }) async {
    final mess = await _db.messDao.createMess(
      name: name,
      description: description,
      location: location,
      currencyCode: currencyCode ?? _prefs.defaultCurrency,
      timezone: timezone ?? _prefs.defaultTimezone,
      notes: notes,
      creatorLabel: creatorLabel ??
          (_prefs.creatorLabel.isEmpty ? null : _prefs.creatorLabel),
    );
    _selectedMessId = mess.id;
    await _prefs.setActiveMessId(mess.id);
    await refreshNow();
    return mess;
  }

  Future<void> updateMess({
    required String id,
    required String name,
    String description = '',
    String location = '',
    required String currencyCode,
    required String timezone,
    String notes = '',
    String? creatorLabel,
    bool confirmCurrencyChange = false,
  }) async {
    await _db.messDao.updateMess(
      id: id,
      name: name,
      description: description,
      location: location,
      currencyCode: currencyCode,
      timezone: timezone,
      notes: notes,
      creatorLabel: creatorLabel,
      confirmCurrencyChange: confirmCurrencyChange,
    );
    await refreshNow();
  }

  Future<void> setArchived(String id, bool archived) async {
    await _db.messDao.setArchived(id, archived);
    await refreshNow();
  }

  Future<void> deleteMessIfEmpty(String id) async {
    await _db.messDao.deleteMessLocallyIfEmpty(id);
    await refreshNow();
  }

  Future<Mess> cloneImportedMess(String sourceMessId, String newName) async {
    final cloned = await _db.sharingDao.cloneMessAsOwn(
      sourceMessId: sourceMessId,
      newName: newName,
    );
    _selectedMessId = cloned.id;
    await _prefs.setActiveMessId(cloned.id);
    await refreshNow();
    return cloned;
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
