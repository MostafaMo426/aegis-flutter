import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/events/domain_event_bus.dart';
import '../../../../core/events/event_bus_provider.dart';
import '../../../../core/providers/isar_provider.dart';
import '../../../../native/usage_stats_channel.dart';
import '../../domain/services/app_session_sync_service.dart';
import '../../../../services/monitoring/mission_status_rollup.dart';
import '../../domain/services/operator_state_classifier.dart';
import '../../data/repositories/isar_awareness_repository.dart';
import '../../domain/entities/awareness_entities.dart';
import '../../domain/repositories/awareness_repository.dart';

const _uuid = Uuid();

final awarenessRepositoryProvider = Provider<AwarenessRepository>((ref) {
  return IsarAwarenessRepository(ref.watch(isarProvider));
});

final usageStatsChannelProvider = Provider<UsageStatsChannel>((ref) {
  return UsageStatsChannel();
});

final appSessionSyncServiceProvider = Provider<AppSessionSyncService>((ref) {
  return AppSessionSyncService(
    usageStatsChannel: ref.watch(usageStatsChannelProvider),
    awarenessRepository: ref.watch(awarenessRepositoryProvider),
    eventBus: ref.watch(domainEventBusProvider),
  );
});

final operatorStateClassifierProvider = Provider<OperatorStateClassifier>((ref) {
  return const OperatorStateClassifier();
});

final missionStatusRollupProvider = Provider<MissionStatusRollup>((ref) {
  return const MissionStatusRollup();
});

/// Recomputes and persists the current OperatorState, and -- new in this
/// slice -- persists a real DriftEvent (Event Processing Spec §6) whenever
/// classification actually resolves to Drifting, rather than only exposing
/// the state transiently. Both OperatorStateChangedEvent and, when
/// applicable, DriftEventDetectedEvent are published on the Domain Event
/// Bus after their respective writes succeed, per Clean Architecture Spec
/// §11's ordering rule.
class CurrentOperatorStateNotifier extends AsyncNotifier<OperatorState?> {
  @override
  Future<OperatorState?> build() async {
    final repository = ref.read(awarenessRepositoryProvider);
    final classifier = ref.read(operatorStateClassifierProvider);
    final syncService = ref.read(appSessionSyncServiceProvider);
    final eventBus = ref.read(domainEventBusProvider);

    final hasAccessResult = await ref.read(usageStatsChannelProvider).hasUsageAccess();
    final hasAccess = hasAccessResult.when(success: (v) => v, failure: (_) => false);

    if (hasAccess) {
      await syncService.syncSince(DateTime.now().subtract(const Duration(hours: 2)));
    }

    final recentSessions = await repository.getSessionsSince(
      DateTime.now().subtract(const Duration(hours: 2)),
    );

    return recentSessions.when(
      success: (sessions) async {
        final currentSession = sessions.isEmpty
            ? null
            : sessions.reduce((a, b) => a.startTime.isAfter(b.startTime) ? a : b);

        final microDriftCount = sessions.where((s) {
          final seconds = s.duration.inSeconds;
          return s.category == AppCategory.drift &&
              seconds >= AppConstants.microDriftMinSeconds &&
              seconds <= AppConstants.microDriftMaxSeconds;
        }).length;

        final classified = classifier.classify(
          now: DateTime.now(),
          lastActivityAt: currentSession?.endTime ?? currentSession?.startTime,
          currentSession: currentSession,
          recentMicroDriftCount: microDriftCount,
          isWithinTypicalSleepWindow: _isLikelySleepHour(DateTime.now()),
        );

        final state = OperatorState(
          id: _uuid.v4(),
          state: classified,
          startTime: DateTime.now(),
          confidence: classifier.confidenceForBasicMode(),
        );

        final recorded = await repository.recordOperatorState(state);
        if (recorded.isFailure) {
          throw recorded.failure;
        }

        eventBus.publish(OperatorStateChangedEvent(recorded.data.id));

        if (classified == OperatorStateType.drifting) {
          // Event Processing Spec §6 defines three severities: Low (single
          // trigger), Medium (repeated same-day), High (repeated across
          // 3+ consecutive days). This slice implements Low/Medium for
          // real, based on the immediate trigger; High requires querying
          // DriftEvent history across multiple days, which is a genuine
          // next increment, not silently included here.
          final severity = microDriftCount >= AppConstants.majorDriftMicroCountThreshold
              ? DriftSeverity.medium
              : DriftSeverity.low;

          final driftEvent = DriftEvent(
            id: _uuid.v4(),
            timestamp: DateTime.now(),
            severity: severity,
            trigger: currentSession == null
                ? 'Repeated brief drift sessions'
                : 'Sustained drift in ${currentSession.appName}',
          );

          final recordedDrift = await repository.recordDriftEvent(driftEvent);
          if (recordedDrift.isSuccess) {
            eventBus.publish(DriftEventDetectedEvent(recordedDrift.data.id));
          }
        }

        return recorded.data;
      },
      failure: (f) async => throw f,
    );
  }

  bool _isLikelySleepHour(DateTime time) => time.hour >= 23 || time.hour < 6;
}

final currentOperatorStateProvider =
    AsyncNotifierProvider<CurrentOperatorStateNotifier, OperatorState?>(
  CurrentOperatorStateNotifier.new,
);
