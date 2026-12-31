import '../../../../core/constants/app_constants.dart';
import '../entities/awareness_entities.dart';

/// Real implementation of the Operator State resolution order specified in
/// the Event Processing Engine Spec §8. Pure function of its inputs — no
/// Isar/Riverpod dependency — so it's directly unit-testable per the
/// Testing Strategy §1's domain-layer priority.
class OperatorStateClassifier {
  const OperatorStateClassifier();

  /// [lastActivityAt] is the end time of the most recent AppSession.
  /// [currentSession] is the in-progress session, if any.
  /// [recentMicroDriftCount] is how many Micro-Drift sessions occurred in
  /// the last [AppConstants.majorDriftWindowMinutes].
  /// [isWithinTypicalSleepWindow] is a caller-supplied heuristic (derived
  /// from historical inactivity patterns, per the spec) — kept as an
  /// explicit parameter here rather than computed inside this classifier,
  /// so the classifier itself stays a pure, easily-tested function.
  OperatorStateType classify({
    required DateTime now,
    required DateTime? lastActivityAt,
    required AppSession? currentSession,
    required int recentMicroDriftCount,
    required bool isWithinTypicalSleepWindow,
  }) {
    final minutesSinceActivity =
        lastActivityAt == null ? 999999 : now.difference(lastActivityAt).inMinutes;

    // Priority 1: Sleeping.
    if (minutesSinceActivity >= AppConstants.sleepingInactivityMinutes &&
        isWithinTypicalSleepWindow) {
      return OperatorStateType.sleeping;
    }

    // Priority 2: Idle.
    if (minutesSinceActivity >= AppConstants.idleInactivityMinutes) {
      return OperatorStateType.idle;
    }

    if (currentSession == null) {
      return OperatorStateType.idle;
    }

    // Priority 3: Recovery.
    if (currentSession.category == AppCategory.recovery) {
      return OperatorStateType.recovery;
    }

    // Priority 4: Drifting — Major Drift condition.
    final sessionSeconds = currentSession.duration.inSeconds;
    final isMajorDriftBySingleSession = currentSession.category == AppCategory.drift &&
        sessionSeconds >= AppConstants.majorDriftSingleSessionSeconds;
    final isMajorDriftByRepetition =
        recentMicroDriftCount >= AppConstants.majorDriftMicroCountThreshold;

    if (isMajorDriftBySingleSession || isMajorDriftByRepetition) {
      return OperatorStateType.drifting;
    }

    // Priority 6: Focused/Learning/Building — Mission-category session.
    // (Priority 5, Avoiding, requires deadline-proximity context this pure
    // classifier doesn't have on its own; the caller composes Avoiding
    // detection at a layer above by checking Mission deadlines before
    // falling back to this method's Drifting/Focused result.)
    if (currentSession.category == AppCategory.mission) {
      return OperatorStateType.focused;
    }

    // A Neutral or brief Drift session that hasn't crossed the Major Drift
    // threshold yet — closest reasonable default is Idle rather than
    // inventing a 9th state.
    return OperatorStateType.idle;
  }

  /// The confidence ceiling for the current monitoring mode, per Event
  /// Processing Spec §8. This MVP slice only implements Basic Mode.
  double confidenceForBasicMode() => AppConstants.basicModeConfidenceCeiling;
}
