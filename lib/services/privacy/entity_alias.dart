/// EntityAlias -- Decision 5/17: the local-only reverse-lookup table
/// between real names/organizations and their abstract roles. Never
/// transmitted in any outbound payload; consulted locally to build a
/// redacted payload before a Tier 1 call, and again to rehydrate the
/// response afterward. Deliberately has no natural feature home (no
/// `relationships` feature exists yet in this codebase) -- it lives under
/// services/privacy/ since that is its sole owner today, per the Clean
/// Architecture Specification's access-restriction rule: only this
/// service may depend on its repository.
enum EntityType { person, organization, place, other }

class EntityAlias {
  const EntityAlias({
    required this.id,
    required this.realValue,
    required this.abstractRole,
    required this.entityType,
    required this.createdAt,
  });

  final String id;
  final String realValue;
  final String abstractRole;
  final EntityType entityType;
  final DateTime createdAt;
}
