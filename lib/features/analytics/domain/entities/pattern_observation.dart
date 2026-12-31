/// A deliberately minimal precursor to the full `Insight` entity the
/// Database Model Specification describes (which needs `sourceEventIds`/
/// `sourceMemoryIds` provenance links per Decision 4, and a `type` enum
/// spanning Pattern/Prediction/Correlation/Warning). Those links point at
/// subsystems -- the Memory System, the full Event model -- that don't
/// exist in this codebase yet, per the Smallest Possible MVP's own scope
/// cut. Rather than fabricate an `Insight` with fields that reference
/// nothing real, this is a smaller, honest entity that PatternEngineWorker
/// can actually populate with real, currently-computable statistics.
/// Upgrading this to the full `Insight` entity is real future work once
/// its prerequisite subsystems exist -- not something to fake here.
class PatternObservation {
  const PatternObservation({
    required this.id,
    required this.computedAt,
    required this.description,
    required this.confidence,
  });

  final String id;
  final DateTime computedAt;
  final String description;

  /// 0.0 - 1.0, computed from actual sample size/consistency -- see
  /// PatternEngineWorker for the real (if simple) formula, not a fixed or
  /// arbitrary value.
  final double confidence;
}
