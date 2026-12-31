import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/app_settings_store.dart';

final appSettingsStoreProvider = Provider<AppSettingsStore>((ref) {
  return createAppSettingsStore();
});

/// Notifier for the onboarding flow's own linear step progression --
/// separate from actual completion, which is owned by
/// OnboardingCompletionNotifier (onboarding_completion_notifier.dart) and
/// is what the GoRouter guard actually consumes, since it needs a real
/// ChangeNotifier to trigger a redirect re-evaluation, not a plain
/// provider read.
class OnboardingStepNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void next() => state++;

  void back() {
    if (state > 0) state--;
  }
}

final onboardingStepProvider = NotifierProvider<OnboardingStepNotifier, int>(
  OnboardingStepNotifier.new,
);
