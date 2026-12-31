/// Domain entity for AggregateBucket -- Database Model Spec §13, Decision 7.
/// This MVP slice implements Day-level buckets only, computed live/on-
/// demand rather than via WorkManager, per the Smallest Possible MVP
/// specification's explicit simplification: "today's AggregateBucket can
/// be computed live/on-demand when the Dashboard renders... This removes
/// the entire WorkManager architecture from the build for now."
class AggregateBucket {
  const AggregateBucket({
    required this.id,
    required this.periodStart,
    required this.periodEnd,
    required this.missionMinutes,
    required this.driftMinutes,
    required this.recoveryMinutes,
    required this.neutralMinutes,
    required this.eventCount,
    required this.finalized,
  });

  final String id;
  final DateTime periodStart;
  final DateTime periodEnd;
  final int missionMinutes;
  final int driftMinutes;
  final int recoveryMinutes;
  final int neutralMinutes;
  final int eventCount;

  /// True once the day is fully over and the bucket won't change again.
  /// Today's own bucket is never finalized while it's still being
  /// computed live -- this MVP slice always recomputes "today" fresh
  /// rather than relying on a stored, possibly-stale value for the
  /// current day.
  final bool finalized;

  int get totalTrackedMinutes => missionMinutes + driftMinutes + recoveryMinutes + neutralMinutes;
}
