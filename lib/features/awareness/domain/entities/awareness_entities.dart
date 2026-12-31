/// Domain entities for the Operator Awareness subsystem — Event Processing
/// Engine Spec §8 (Operator State Computation) and §6 (Drift Detection).
library features.awareness.domain.entities;

/// The 8 mutually-exclusive Operator States, per Phase 15 and confirmed by
/// Decision 4's clarification (Operator State is distinct from the coarser
/// Mission Status badge).
enum OperatorStateType {
  focused,
  learning,
  building,
  recovery,
  drifting,
  avoiding,
  idle,
  sleeping,
}

enum AppCategory { mission, neutral, recovery, drift }

class AppSession {
  const AppSession({
    required this.id,
    required this.packageName,
    required this.appName,
    required this.category,
    required this.startTime,
    this.endTime,
  });

  final String id;
  final String packageName;
  final String appName;
  final AppCategory category;
  final DateTime startTime;
  final DateTime? endTime;

  Duration get duration => (endTime ?? DateTime.now()).difference(startTime);
}

class OperatorState {
  const OperatorState({
    required this.id,
    required this.state,
    required this.startTime,
    required this.confidence,
    this.endTime,
    this.reason = '',
  });

  final String id;
  final OperatorStateType state;
  final DateTime startTime;
  final DateTime? endTime;

  /// 0.0 - 1.0. Basic Mode caps this at ~0.70 per Event Processing Spec §8;
  /// Advanced Mode (not in this MVP slice) allows up to ~0.98.
  final double confidence;
  final String reason;
}

enum DriftSeverity { low, medium, high }

class DriftEvent {
  const DriftEvent({
    required this.id,
    required this.timestamp,
    required this.severity,
    this.trigger = '',
    this.resolved = false,
  });

  final String id;
  final DateTime timestamp;
  final DriftSeverity severity;
  final String trigger;
  final bool resolved;
}
