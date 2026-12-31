/// IdentitySnapshot -- Phase 18's 13-attribute Identity Vector, Database
/// Model Spec §5. Every attribute is nullable by design, matching the
/// precedent the Event Processing Specification §13 itself already
/// established for Leadership/Emotional Stability ("no clean proxy
/// currently exists... flagged as an open gap, not guessed at"): where a
/// signal's underlying subsystem doesn't exist in this codebase yet
/// (Knowledge Graph for Learning/Curiosity/Technical Competence,
/// HealthMetric for Health), the attribute stays null rather than a
/// fabricated default. `identityScore` is the mean of only the non-null
/// attributes, never treating an absent attribute as zero.
enum IdentitySnapshotTrigger { weekly, monthly, manualCheckpoint }

class IdentitySnapshot {
  const IdentitySnapshot({
    required this.id,
    required this.timestamp,
    required this.triggerSource,
    required this.identityScore,
    this.discipline,
    this.focus,
    this.learning,
    this.execution,
    this.consistency,
    this.health,
    this.resilience,
    this.integrity,
    this.curiosity,
    this.technicalCompetence,
    this.leadership,
    this.emotionalStability,
    this.missionCommitment,
  });

  final String id;
  final DateTime timestamp;
  final IdentitySnapshotTrigger triggerSource;

  /// Mean of whichever attributes below are non-null at computation time.
  final double identityScore;

  final double? discipline;
  final double? focus;
  final double? learning;
  final double? execution;
  final double? consistency;
  final double? health;
  final double? resilience;
  final double? integrity;
  final double? curiosity;
  final double? technicalCompetence;
  final double? leadership;
  final double? emotionalStability;
  final double? missionCommitment;

  Map<String, double?> get attributesByName => {
        'discipline': discipline,
        'focus': focus,
        'learning': learning,
        'execution': execution,
        'consistency': consistency,
        'health': health,
        'resilience': resilience,
        'integrity': integrity,
        'curiosity': curiosity,
        'technicalCompetence': technicalCompetence,
        'leadership': leadership,
        'emotionalStability': emotionalStability,
        'missionCommitment': missionCommitment,
      };
}
