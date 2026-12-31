import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/app_settings_store.dart';
import 'onboarding_providers.dart';

/// GoRouter's `redirect` callback only re-runs when something notifies it
/// via `refreshListenable` -- a plain Riverpod Provider read inside
/// `redirect` would see a stale value forever after onboarding completes,
/// since nothing would tell GoRouter to re-evaluate. This ChangeNotifier is
/// the real fix: OnboardingCompletionScreen calls `markComplete()`, which
/// both persists the flag via AppSettingsStore and notifies GoRouter to
/// redirect away from /onboarding immediately.
class OnboardingCompletionNotifier extends ChangeNotifier {
  OnboardingCompletionNotifier(this._store);

  final AppSettingsStore _store;

  bool get isComplete => _store.onboardingComplete;

  Future<void> markComplete() async {
    await _store.setOnboardingComplete(true);
    notifyListeners();
  }
}

final onboardingCompletionNotifierProvider = Provider<OnboardingCompletionNotifier>((ref) {
  return OnboardingCompletionNotifier(ref.watch(appSettingsStoreProvider));
});
