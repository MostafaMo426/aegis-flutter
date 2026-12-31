import '../entities/mission.dart';

/// Mission Guardian's Tier 3 (Deterministic) behavior -- AI System Spec
/// §2.5: a pure Rule Engine sweep, no narrative, just numbers and a fixed
/// severity flag. Deadline-proximity math only in this MVP slice -- the
/// fuller version also weighs recent DriftEvents and NonNegotiable
/// violations tied to the Mission, which arrive in a later slice once
/// those linkages exist.
enum MissionSeverity { onTrack, atRisk, critical }

class MissionGuardianEngine {
  const MissionGuardianEngine();

  MissionGuardianResult evaluate(Mission mission) {
    final target = mission.targetDate;
    if (target == null) {
      return const MissionGuardianResult(
        severity: MissionSeverity.onTrack,
        summary: 'No deadline set.',
      );
    }

    final now = DateTime.now();
    final totalWindow = target.difference(mission.startDate ?? mission.createdAt).inDays;
    final remainingDays = target.difference(now).inDays;

    if (remainingDays < 0) {
      return MissionGuardianResult(
        severity: MissionSeverity.critical,
        summary: 'Target date passed ${remainingDays.abs()} day(s) ago.',
      );
    }

    if (totalWindow <= 0) {
      return MissionGuardianResult(
        severity: remainingDays <= 1 ? MissionSeverity.critical : MissionSeverity.onTrack,
        summary: '$remainingDays day(s) remaining.',
      );
    }

    final remainingRatio = remainingDays / totalWindow;

    final MissionSeverity severity;
    if (remainingRatio <= 0.1) {
      severity = MissionSeverity.critical;
    } else if (remainingRatio <= 0.3) {
      severity = MissionSeverity.atRisk;
    } else {
      severity = MissionSeverity.onTrack;
    }

    return MissionGuardianResult(
      severity: severity,
      summary: '$remainingDays day(s) remaining of $totalWindow.',
    );
  }
}

class MissionGuardianResult {
  const MissionGuardianResult({required this.severity, required this.summary});

  final MissionSeverity severity;
  final String summary;
}
