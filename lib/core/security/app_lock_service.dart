import 'package:material_ui/material_ui.dart';
import 'package:local_auth/local_auth.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:provider/provider.dart';

class AppLockService {
  static final LocalAuthentication _auth = LocalAuthentication();

  static Future<bool> isDeviceAuthAvailable() async {
    try {
      final supported = await _auth.isDeviceSupported();
      final canCheck = await _auth.canCheckBiometrics;
      return supported || canCheck;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> authenticate({
    String reason = 'Unlock Mess Ledger to view your local financial records',
  }) async {
    try {
      return await _auth.authenticate(
        localizedReason: reason,
      );
    } catch (_) {
      return false;
    }
  }
}

class AppLockGate extends StatefulWidget {
  const AppLockGate({super.key, required this.child});

  final Widget child;

  @override
  State<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends State<AppLockGate> with WidgetsBindingObserver {
  bool _unlocked = true;
  bool _authenticating = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && context.read<PreferencesService>().appLockEnabled) {
        setState(() => _unlocked = false);
        _promptUnlock();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    final lockEnabled = context.read<PreferencesService>().appLockEnabled;
    if (!lockEnabled) return;
    if (state == AppLifecycleState.paused) {
      setState(() => _unlocked = false);
    } else if (state == AppLifecycleState.resumed && !_unlocked && !_authenticating) {
      _promptUnlock();
    }
  }

  Future<void> _promptUnlock() async {
    if (_authenticating) return;
    setState(() => _authenticating = true);
    final ok = await AppLockService.authenticate();
    if (mounted) {
      setState(() {
        _authenticating = false;
        if (ok) _unlocked = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final lockEnabled = context.watch<PreferencesService>().appLockEnabled;
    if (!lockEnabled || _unlocked) {
      return widget.child;
    }
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.lock_outline,
                size: 64,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                'Mess Ledger Locked',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Authenticate with your device screen lock or biometrics to continue.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _authenticating ? null : _promptUnlock,
                icon: const Icon(Icons.fingerprint),
                label: Text(_authenticating ? 'Verifying...' : 'Unlock'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
