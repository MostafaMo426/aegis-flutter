import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/events/event_bus_provider.dart';
import '../../../../core/providers/isar_provider.dart';
import '../../data/repositories/isar_focus_repository.dart';
import '../../domain/entities/focus_session.dart';
import '../../domain/repositories/focus_repository.dart';
import '../../domain/usecases/focus_usecases.dart';

final focusRepositoryProvider = Provider<FocusRepository>((ref) {
  return IsarFocusRepository(ref.watch(isarProvider));
});

final startFocusSessionProvider = Provider<StartFocusSession>((ref) {
  return StartFocusSession(ref.watch(focusRepositoryProvider));
});

final endFocusSessionProvider = Provider<EndFocusSession>((ref) {
  return EndFocusSession(ref.watch(focusRepositoryProvider), ref.watch(domainEventBusProvider));
});

final getRecentFocusSessionsProvider = Provider<GetRecentFocusSessions>((ref) {
  return GetRecentFocusSessions(ref.watch(focusRepositoryProvider));
});

/// This build has no Advanced Mode (Basic Mode only, per the Smallest
/// Possible MVP scope) -- always false, threaded explicitly into
/// StartFocusSession rather than left for that use case to assume.
final isAdvancedModeActiveProvider = Provider<bool>((ref) => false);

class ActiveFocusSessionNotifier extends AsyncNotifier<FocusSession?> {
  @override
  Future<FocusSession?> build() async {
    final result = await ref.read(focusRepositoryProvider).getActiveSession();
    return result.when(success: (session) => session, failure: (f) => throw f);
  }

  Future<void> start({required FocusLockMode lockMode, String? missionId}) async {
    final result = await ref.read(startFocusSessionProvider).call(
          lockMode: lockMode,
          isAdvancedModeActive: ref.read(isAdvancedModeActiveProvider),
          missionId: missionId,
        );
    result.when(success: (_) => ref.invalidateSelf(), failure: (f) => throw f);
  }

  Future<void> end({required bool completed}) async {
    final current = state.valueOrNull;
    if (current == null) return;
    final result = await ref.read(endFocusSessionProvider).call(current.id, completed: completed);
    result.when(success: (_) => ref.invalidateSelf(), failure: (f) => throw f);
  }
}

final activeFocusSessionProvider =
    AsyncNotifierProvider<ActiveFocusSessionNotifier, FocusSession?>(
  ActiveFocusSessionNotifier.new,
);

final recentFocusSessionsProvider = FutureProvider<List<FocusSession>>((ref) async {
  final result = await ref.read(getRecentFocusSessionsProvider).call();
  return result.when(success: (sessions) => sessions, failure: (f) => throw f);
});
