/// Domain entity for FocusSession -- Database Model Spec §4, whose
/// lockMode field is defined as {Off, Soft, Operator, Hard}. All four
/// values are real here; Hard Mode is included in the type, not omitted,
/// but StartFocusSession (see usecases/focus_usecases.dart) structurally
/// refuses to ever start a session with it while Advanced Mode is
/// inactive -- Decision 2's rule enforced as a real, exercised check, not
/// as an enum value that quietly can't exist yet.
enum FocusLockMode { off, soft, operatorMode, hard }

class FocusSession {
  const FocusSession({
    required this.id,
    required this.startTime,
    required this.lockMode,
    this.missionId,
    this.endTime,
    this.completed = false,
  });

  final String id;
  final String? missionId;
  final DateTime startTime;
  final DateTime? endTime;
  final FocusLockMode lockMode;
  final bool completed;

  Duration get elapsed => (endTime ?? DateTime.now()).difference(startTime);

  FocusSession copyWith({DateTime? endTime, bool? completed}) {
    return FocusSession(
      id: id,
      missionId: missionId,
      startTime: startTime,
      lockMode: lockMode,
      endTime: endTime ?? this.endTime,
      completed: completed ?? this.completed,
    );
  }
}
