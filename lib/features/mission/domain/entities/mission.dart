/// Domain entity for Mission — pure Dart, no Isar/Flutter imports, per the
/// Clean Architecture Specification's domain-layer rule. The Isar-annotated
/// mirror of this lives in data/models/mission_model.dart; a mapper
/// translates between the two.
enum MissionStatus { active, completed, abandoned }

class Mission {
  const Mission({
    required this.id,
    required this.title,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.description = '',
    this.priority = 0,
    this.startDate,
    this.targetDate,
    this.category = '',
  });

  final String id;
  final String title;
  final String description;
  final MissionStatus status;
  final int priority;
  final DateTime? startDate;
  final DateTime? targetDate;
  final String category;
  final DateTime createdAt;
  final DateTime updatedAt;

  Mission copyWith({
    String? title,
    String? description,
    MissionStatus? status,
    int? priority,
    DateTime? startDate,
    DateTime? targetDate,
    String? category,
    DateTime? updatedAt,
  }) {
    return Mission(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      startDate: startDate ?? this.startDate,
      targetDate: targetDate ?? this.targetDate,
      category: category ?? this.category,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }
}
