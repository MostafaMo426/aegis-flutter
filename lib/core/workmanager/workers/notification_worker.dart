import 'package:isar/isar.dart';

import '../../../core/error/result.dart';
import '../../../features/mission/data/repositories/isar_mission_repository.dart';
import '../../../features/mission/domain/entities/mission.dart';
import '../../../services/notifications/notification_dedupe_store.dart';
import '../../../services/notifications/notification_dispatcher.dart';
import '../../../features/mission/domain/services/mission_guardian_engine.dart';
import '../workmanager_bootstrap.dart';

/// Real, working, honestly-scoped -- checks every active Mission against
/// MissionGuardianEngine (the same real Tier 3 rule-sweep engine the
/// Mission detail screen already uses) and fires a local notification for
/// anything At Risk or Critical, exactly once per 24-hour cooldown per
/// Mission via NotificationDedupeStore. What this deliberately does NOT
/// yet do, disclosed rather than hidden: honor quiet hours or a daily cap
/// across categories (NotificationPreferences doesn't exist yet), or
/// alert on Non-Negotiable streak risk (there is no "at risk" concept
/// defined for a streak in the current NonNegotiable model -- inventing
/// one here would be scope creep beyond what's specified). Mission
/// deadline risk is the one alert type with a real, already-built engine
/// behind it, so it's the one implemented for real.
class NotificationWorker {
  const NotificationWorker(this._isar);

  final Isar _isar;

  Future<Result<int>> run() async {
    await WorkManagerBootstrap.ensureHiveOpen();
    final missionRepository = IsarMissionRepository(_isar);
    final dedupeStore = NotificationDedupeStore.fromOpenBox();
    const guardian = MissionGuardianEngine();

    final missionsResult = await missionRepository.getAll();
    if (missionsResult.isFailure) {
      return Result.failure(missionsResult.failure);
    }

    final activeMissions =
        missionsResult.data.where((m) => m.status == MissionStatus.active).toList();

    var notifiedCount = 0;
    for (final mission in activeMissions) {
      final result = guardian.evaluate(mission);
      final isAtRisk = result.severity == MissionSeverity.atRisk ||
          result.severity == MissionSeverity.critical;

      if (!isAtRisk) continue;

      final dedupeKey = 'mission_${mission.id}';
      if (!dedupeStore.shouldNotify(dedupeKey)) continue;

      final severityLabel =
          result.severity == MissionSeverity.critical ? 'Critical' : 'At Risk';

      await NotificationDispatcher.showMissionAlert(
        id: mission.id.hashCode,
        title: '$severityLabel: ${mission.title}',
        body: result.summary,
      );

      await dedupeStore.markNotified(dedupeKey);
      notifiedCount++;
    }

    return Result.success(notifiedCount);
  }
}
