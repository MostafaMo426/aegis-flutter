import '../../features/awareness/domain/entities/awareness_entities.dart';

/// The 5-value coarse badge shown on the Command Center top bar — distinct
/// from OperatorStateType per Decision 5's clarification. Computed *from*
/// OperatorStateType by MissionStatusRollup below, never stored directly.
enum MissionStatusBadge { onMission, focusSession, recovery, missionDrift, unassigned }

/// Real implementation of Decision 13's rollup table. Pure function, no
/// framework dependency, directly unit-testable — including its own
/// documented approximation (Idle -> Unassigned) rather than a smoothed-over
/// version of it.
class MissionStatusRollup {
  const MissionStatusRollup();

  /// [hasActiveMission] and [activityLinkedToMission] are supplied by the
  /// caller (Mission repository + AppCategoryOverride lookup respectively)
  /// rather than computed here, keeping this class a pure mapping function.
  MissionStatusResult resolve({
    required OperatorStateType operatorState,
    required bool hasActiveMission,
    required bool activityLinkedToMission,
  }) {
    if (!hasActiveMission) {
      return const MissionStatusResult(
        status: MissionStatusBadge.unassigned,
        hasActiveMission: false,
      );
    }

    if (operatorState == OperatorStateType.sleeping) {
      // Per Decision 13: the badge is suspended, not forced into one of the
      // five values. Callers should check `isSleeping` and render a
      // "Sleeping" indicator instead of any MissionStatusBadge value.
      return const MissionStatusResult(
        status: null,
        hasActiveMission: true,
        isSleeping: true,
      );
    }

    if (operatorState == OperatorStateType.recovery) {
      return const MissionStatusResult(
        status: MissionStatusBadge.recovery,
        hasActiveMission: true,
      );
    }

    final isValueAlignedEffort = operatorState == OperatorStateType.focused ||
        operatorState == OperatorStateType.learning ||
        operatorState == OperatorStateType.building;

    if (isValueAlignedEffort) {
      return MissionStatusResult(
        status: activityLinkedToMission ? MissionStatusBadge.onMission : MissionStatusBadge.focusSession,
        hasActiveMission: true,
      );
    }

    final isDriftLike =
        operatorState == OperatorStateType.drifting || operatorState == OperatorStateType.avoiding;

    if (isDriftLike) {
      return const MissionStatusResult(
        status: MissionStatusBadge.missionDrift,
        hasActiveMission: true,
      );
    }

    // operatorState == idle. Documented approximation per Decision 13 --
    // this reuses the Unassigned value even though a Mission does exist;
    // hasActiveMission stays true so callers can disambiguate if needed.
    return const MissionStatusResult(
      status: MissionStatusBadge.unassigned,
      hasActiveMission: true,
    );
  }
}

class MissionStatusResult {
  const MissionStatusResult({
    required this.status,
    required this.hasActiveMission,
    this.isSleeping = false,
  });

  /// Null only when [isSleeping] is true.
  final MissionStatusBadge? status;
  final bool hasActiveMission;
  final bool isSleeping;
}
