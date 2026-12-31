/// Domain entities for the Identity Evolution subsystem — Phase 18, scoped
/// down for this MVP slice per the Smallest Possible MVP spec: AlterEgo is
/// kept as a static reference document (no computed IdentitySnapshot vector
/// yet), and NonNegotiable/NonNegotiableViolation are kept in their full
/// form since they're cheap and central to the "logged, not judged" design
/// principle.
library features.identity.domain.entities;

class AlterEgo {
  const AlterEgo({
    required this.name,
    required this.missionStatement,
    required this.values,
    required this.updatedAt,
    this.desiredAttributes = const {},
  });

  final String name;
  final String missionStatement;
  final List<String> values;
  final DateTime updatedAt;

  /// Real, user-stated desired values for any of the 13 Identity
  /// attributes -- the only thing that makes Identity Gap (desired minus
  /// current) honestly computable. Empty by default; an attribute with no
  /// entry here simply has no Gap value. Never inferred or defaulted on
  /// the user's behalf.
  final Map<String, double> desiredAttributes;

  AlterEgo copyWith({
    String? name,
    String? missionStatement,
    List<String>? values,
    Map<String, double>? desiredAttributes,
  }) {
    return AlterEgo(
      name: name ?? this.name,
      missionStatement: missionStatement ?? this.missionStatement,
      values: values ?? this.values,
      desiredAttributes: desiredAttributes ?? this.desiredAttributes,
      updatedAt: DateTime.now(),
    );
  }
}

class NonNegotiable {
  const NonNegotiable({
    required this.id,
    required this.title,
    required this.category,
    required this.active,
    required this.createdAt,
    this.description = '',
  });

  final String id;
  final String title;
  final String description;
  final String category;
  final bool active;
  final DateTime createdAt;
}

/// Deliberately has no severity/judgment field, per the "logged, not judged"
/// principle established from Phase 18 onward — this is a type-level
/// enforcement, not just a convention the UI happens to follow.
class NonNegotiableViolation {
  const NonNegotiableViolation({
    required this.id,
    required this.nonNegotiableId,
    required this.timestamp,
    this.note = '',
  });

  final String id;
  final String nonNegotiableId;
  final DateTime timestamp;
  final String note;
}
