import 'package:isar/isar.dart';

import '../../core/error/result.dart';
import 'entity_alias.dart';

part 'entity_alias_store.g.dart';

@collection
class EntityAliasModel {
  EntityAliasModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  /// Encrypted at rest via the same database-level AES-256 encryption as
  /// every other collection (Security Spec §3) -- there is no *additional*
  /// field-level encryption layer implemented in this slice; Security Spec
  /// §3's proposed *second, independently-keyed* layer for this specific
  /// collection is flagged as a real, deliberate gap, not silently claimed
  /// as done. It remains an Alpha-stage hardening step per the
  /// Implementation Blueprint's Layer 14, not part of this MVP slice.
  @Index()
  late String realValue;

  @Index()
  late String abstractRole;

  @enumerated
  late EntityTypeModel entityType;

  late DateTime createdAt;
}

enum EntityTypeModel { person, organization, place, other }

/// Not a general-purpose repository interface exposed through the DI graph
/// to arbitrary features -- per Clean Architecture Spec §10, this class is
/// only ever constructed inside services/privacy/. No provider anywhere in
/// features/ imports this file; that boundary is enforced by convention
/// and code review in this slice (a hard compile-time DI restriction would
/// need a custom lint rule, which is a reasonable later hardening step,
/// not implemented here).
class EntityAliasStore {
  const EntityAliasStore(this._isar);

  final Isar _isar;

  Future<Result<EntityAlias?>> findByRealValue(String realValue) async {
    try {
      final model =
          await _isar.entityAliasModels.filter().realValueEqualTo(realValue).findFirst();
      return Result.success(model == null ? null : _toEntity(model));
    } catch (e) {
      return Result.failure(CacheFailure('Failed to look up entity alias: $e'));
    }
  }

  Future<Result<EntityAlias?>> findByAbstractRole(String abstractRole) async {
    try {
      final model =
          await _isar.entityAliasModels.filter().abstractRoleEqualTo(abstractRole).findFirst();
      return Result.success(model == null ? null : _toEntity(model));
    } catch (e) {
      return Result.failure(CacheFailure('Failed to look up entity alias: $e'));
    }
  }

  Future<Result<EntityAlias>> create(EntityAlias alias) async {
    try {
      final model = EntityAliasModel()
        ..uuid = alias.id
        ..realValue = alias.realValue
        ..abstractRole = alias.abstractRole
        ..entityType = EntityTypeModel.values[alias.entityType.index]
        ..createdAt = alias.createdAt;
      await _isar.writeTxn(() => _isar.entityAliasModels.put(model));
      return Result.success(alias);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to create entity alias: $e'));
    }
  }

  Future<Result<List<EntityAlias>>> getAll() async {
    try {
      final models = await _isar.entityAliasModels.where().findAll();
      return Result.success(models.map(_toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load entity aliases: $e'));
    }
  }

  EntityAlias _toEntity(EntityAliasModel model) {
    return EntityAlias(
      id: model.uuid,
      realValue: model.realValue,
      abstractRole: model.abstractRole,
      entityType: EntityType.values[model.entityType.index],
      createdAt: model.createdAt,
    );
  }
}
