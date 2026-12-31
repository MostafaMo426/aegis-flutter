import 'package:uuid/uuid.dart';

import '../../../../core/error/result.dart';
import '../../../awareness/domain/entities/awareness_entities.dart';
import '../../../awareness/domain/repositories/awareness_repository.dart';
import '../../../mission/domain/entities/mission.dart';
import '../../../mission/domain/repositories/mission_repository.dart';
import '../entities/identity_entities.dart';
import '../entities/identity_snapshot.dart';
import '../repositories/identity_repository.dart';

const _uuid = Uuid();

/// Real computation for the 5 of 13 Identity attributes this codebase can
/// honestly derive right now. The remaining 8 (focus, learning, health,
/// integrity, curiosity, technicalCompetence, leadership,
/// emotionalStability) stay null -- their proxies need subsystems
/// (Knowledge Graph, HealthMetric) that don't exist yet.
class IdentityVectorService {
  const IdentityVectorService({
    required IdentityRepository identityRepository,
    required MissionRepository missionRepository,
    required AwarenessRepository awarenessRepository,
  })  : _identityRepository = identityRepository,
        _missionRepository = missionRepository,
        _awarenessRepository = awarenessRepository;

  final IdentityRepository _identityRepository;
  final MissionRepository _missionRepository;
  final AwarenessRepository _awarenessRepository;

  Future<Result<IdentitySnapshot>> computeAndSave({
    required IdentitySnapshotTrigger trigger,
  }) async {
    final nonNegotiablesResult = await _identityRepository.getActiveNonNegotiables();
    if (nonNegotiablesResult.isFailure) {
      return Result.failure(nonNegotiablesResult.failure);
    }

    final missionsResult = await _missionRepository.getAll();
    if (missionsResult.isFailure) {
      return Result.failure(missionsResult.failure);
    }

    final thirtyDaysAgo = DateTime.now().subtract(const Duration(days: 30));
    final driftEventsResult = await _awarenessRepository.getDriftEventsSince(thirtyDaysAgo);
    if (driftEventsResult.isFailure) {
      return Result.failure(driftEventsResult.failure);
    }

    final nonNegotiables = nonNegotiablesResult.data;
    final missions = missionsResult.data;
    final driftEvents = driftEventsResult.data;

    final discipline = await _computeDiscipline(nonNegotiables);
    final consistency = await _computeConsistency(nonNegotiables);
    final execution = _computeExecution(missions);
    final missionCommitment = _computeMissionCommitment(missions);
    final resilience = _computeResilience(driftEvents);

    final attributes = <double?>[discipline, consistency, execution, missionCommitment, resilience];
    final nonNullAttributes = attributes.whereType<double>().toList();
    final identityScore = nonNullAttributes.isEmpty
        ? 0.0
        : nonNullAttributes.reduce((a, b) => a + b) / nonNullAttributes.length;

    final snapshot = IdentitySnapshot(
      id: _uuid.v4(),
      timestamp: DateTime.now(),
      triggerSource: trigger,
      identityScore: identityScore,
      discipline: discipline,
      consistency: consistency,
      execution: execution,
      missionCommitment: missionCommitment,
      resilience: resilience,
    );

    return _identityRepository.saveIdentitySnapshot(snapshot);
  }

  Future<double?> _computeDiscipline(List<NonNegotiable> nonNegotiables) async {
    if (nonNegotiables.isEmpty) return null;
    var streakOf7PlusCount = 0;
    for (final n in nonNegotiables) {
      final streakResult = await _identityRepository.getCurrentStreakDays(n.id, n.createdAt);
      final streak = streakResult.when(success: (days) => days, failure: (_) => null);
      if (streak != null && streak >= 7) streakOf7PlusCount++;
    }
    return (streakOf7PlusCount / nonNegotiables.length * 100).clamp(0.0, 100.0);
  }

  Future<double?> _computeConsistency(List<NonNegotiable> nonNegotiables) async {
    if (nonNegotiables.isEmpty) return null;
    var totalStreak = 0;
    var countedItems = 0;
    for (final n in nonNegotiables) {
      final streakResult = await _identityRepository.getCurrentStreakDays(n.id, n.createdAt);
      final streak = streakResult.when(success: (days) => days, failure: (_) => null);
      if (streak != null) {
        totalStreak += streak;
        countedItems++;
      }
    }
    if (countedItems == 0) return null;
    final meanStreak = totalStreak / countedItems;
    return (meanStreak / 30 * 100).clamp(0.0, 100.0);
  }

  double? _computeExecution(List<Mission> missions) {
    final completed = missions.where((m) => m.status == MissionStatus.completed).length;
    final abandoned = missions.where((m) => m.status == MissionStatus.abandoned).length;
    final total = completed + abandoned;
    if (total == 0) return null;
    return (completed / total * 100).clamp(0.0, 100.0);
  }

  double? _computeMissionCommitment(List<Mission> missions) {
    final completed = missions.where((m) => m.status == MissionStatus.completed).length;
    final abandoned = missions.where((m) => m.status == MissionStatus.abandoned).length;
    final active = missions.where((m) => m.status == MissionStatus.active).length;
    final total = completed + abandoned + active;
    if (total == 0) return null;
    return ((total - abandoned) / total * 100).clamp(0.0, 100.0);
  }

  double? _computeResilience(List<DriftEvent> driftEvents) {
    if (driftEvents.isEmpty) return null;
    final resolvedCount = driftEvents.where((d) => d.resolved).length;
    return (resolvedCount / driftEvents.length * 100).clamp(0.0, 100.0);
  }
}
