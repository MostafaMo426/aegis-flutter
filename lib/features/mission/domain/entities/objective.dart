/// Domain entities for Objective and Action — the two levels beneath
/// Mission in the Mission Queue hierarchy (Mission > Objective > Action).
class Objective {
  const Objective({
    required this.id,
    required this.missionId,
    required this.title,
    required this.createdAt,
    required this.updatedAt,
    this.description = '',
    this.completionPercent = 0,
    this.dueDate,
  });

  final String id;
  final String missionId;
  final String title;
  final String description;
  final int completionPercent;
  final DateTime? dueDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  Objective copyWith({
    String? title,
    String? description,
    int? completionPercent,
    DateTime? dueDate,
    DateTime? updatedAt,
  }) {
    return Objective(
      id: id,
      missionId: missionId,
      title: title ?? this.title,
      description: description ?? this.description,
      completionPercent: completionPercent ?? this.completionPercent,
      dueDate: dueDate ?? this.dueDate,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }
}

/// Named `TaskAction`, not `Action` — Flutter's own `material.dart`/`widgets.dart`
/// exports an `Action<T>` intent-handling class, and every screen in this app
/// will need both Flutter widgets and this domain entity in the same file.
/// Avoiding the collision now is cheaper than an import-alias workaround later.
class TaskAction {
  const TaskAction({
    required this.id,
    required this.objectiveId,
    required this.title,
    required this.done,
    required this.createdAt,
    this.dueDate,
    this.completedAt,
  });

  final String id;
  final String objectiveId;
  final String title;
  final bool done;
  final DateTime? dueDate;
  final DateTime createdAt;
  final DateTime? completedAt;

  TaskAction copyWith({String? title, bool? done, DateTime? dueDate, DateTime? completedAt}) {
    return TaskAction(
      id: id,
      objectiveId: objectiveId,
      title: title ?? this.title,
      done: done ?? this.done,
      dueDate: dueDate ?? this.dueDate,
      createdAt: createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
