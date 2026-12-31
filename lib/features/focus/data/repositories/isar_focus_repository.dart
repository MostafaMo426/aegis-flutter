import 'package:isar/isar.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/error/result.dart';
import '../../domain/entities/focus_session.dart';
import '../../domain/repositories/focus_repository.dart';
import '../models/focus_session_model.dart';

const _uuid = Uuid();

class IsarFocusRepository implements FocusRepository {
  const IsarFocusRepository(this._isar);

  final Isar _isar;

  @override
  Future<Result<FocusSession>> startSession({
    required FocusLockMode lockMode,
    String? missionId,
  }) async {
    try {
      final session = FocusSession(
        id: _uuid.v4(),
        startTime: DateTime.now(),
        lockMode: lockMode,
        missionId: missionId,
      );
      final model = FocusSessionMapper.toModel(session);
      await _isar.writeTxn(() => _isar.focusSessionModels.put(model));
      return Result.success(session);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to start focus session: $e'));
    }
  }

  @override
  Future<Result<FocusSession>> endSession(String sessionId, {required bool completed}) async {
    try {
      final existing = await _isar.focusSessionModels.filter().uuidEqualTo(sessionId).findFirst();
      if (existing == null) {
        return Result.failure(NotFoundFailure('FocusSession $sessionId not found.'));
      }
      existing.endTime = DateTime.now();
      existing.completed = completed;
      await _isar.writeTxn(() => _isar.focusSessionModels.put(existing));
      return Result.success(FocusSessionMapper.toEntity(existing));
    } catch (e) {
      return Result.failure(CacheFailure('Failed to end focus session: $e'));
    }
  }

  @override
  Future<Result<FocusSession?>> getActiveSession() async {
    try {
      final model = await _isar.focusSessionModels.filter().endTimeIsNull().findFirst();
      return Result.success(model == null ? null : FocusSessionMapper.toEntity(model));
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load active session: $e'));
    }
  }

  @override
  Future<Result<List<FocusSession>>> getRecentSessions({int limit = 10}) async {
    try {
      final models = await _isar.focusSessionModels
          .where()
          .sortByStartTimeDesc()
          .limit(limit)
          .findAll();
      return Result.success(models.map(FocusSessionMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load recent sessions: $e'));
    }
  }
}
