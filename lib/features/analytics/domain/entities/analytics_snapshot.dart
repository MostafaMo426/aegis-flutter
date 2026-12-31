/// Domain entity for AnalyticsSnapshot -- Database Model Spec §13.
///
/// Honest scoping disclosed directly, not glossed over: Phase 14 defines
/// nine weighted scores plus a composite Operator Score, several of which
/// (Identity Score, Learning Score, Future Alignment Score) require
/// subsystems that do not exist in this codebase (IdentitySnapshot's
/// computed vector, the Knowledge Graph, Memory System -- all explicitly
/// postponed per the Smallest Possible MVP specification). Rather than
/// fabricate placeholder scores for subsystems that don't exist, this
/// entity captures only the scores that are honestly derivable from real,
/// existing data: Mission Score and Drift Score, both computed directly
/// from a finalized AggregateBucket's real minute counts. Extending this
/// entity with the remaining Phase 14 scores is real future work, gated on
/// those subsystems actually being built -- not something to fake here.
class AnalyticsSnapshot {
  const AnalyticsSnapshot({
    required this.id,
    required this.date,
    required this.missionScore,
    required this.driftScore,
    required this.totalTrackedMinutes,
    required this.sourceBucketId,
    required this.createdAt,
  });

  final String id;
  final DateTime date;

  /// 0-100: missionMinutes / totalTrackedMinutes, per Phase 14's general
  /// scoring shape (a proportion of tracked time), computed from the real
  /// AggregateBucket this snapshot was derived from.
  final double missionScore;

  /// 0-100: 100 - (driftMinutes / totalTrackedMinutes), so a higher score
  /// consistently means "better" across both scores, matching the
  /// direction Phase 14's scores are meant to read in.
  final double driftScore;

  final int totalTrackedMinutes;

  /// Links back to the AggregateBucket this was computed from -- so the
  /// snapshot can always be traced to, and reproduced from, its real
  /// source data (Decision 4's provenance-linking pattern, applied here).
  final String sourceBucketId;

  final DateTime createdAt;
}
