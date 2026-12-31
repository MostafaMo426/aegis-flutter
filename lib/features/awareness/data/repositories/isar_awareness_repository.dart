import 'package:isar/isar.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/error/result.dart';
import '../../domain/entities/awareness_entities.dart';
import '../../domain/repositories/awareness_repository.dart';
import '../models/app_session_model.dart';
import '../models/drift_event_model.dart';
import '../models/operator_state_model.dart';

const _uuid = Uuid();

class IsarAwarenessRepository implements AwarenessRepository {
  const IsarAwarenessRepository(this._isar);

  final Isar _isar;

  @override
  Future<Result<AppSession>> startAppSession({
    required String packageName,
    required String appName,
    required AppCategory category,
  }) async {
    try {
      final session = AppSession(
        id: _uuid.v4(),
        packageName: packageName,
        appName: appName,
        category: category,
        startTime: DateTime.now(),
      );
      final model = AppSessionMapper.toModel(session);
      await _isar.writeTxn(() => _isar.appSessionModels.put(model));
      return Result.success(session);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to start app session: $e'));
    }
  }

  @override
  Future<Result<AppSession>> recordSession(AppSession session) async {
    try {
      final model = AppSessionMapper.toModel(session);
      await _isar.writeTxn(() => _isar.appSessionModels.put(model));
      return Result.success(session);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to record session: $e'));
    }
  }

  @override
  Future<Result<void>> endAppSession(String sessionId, DateTime endTime) async {
    try {
      final model = await _isar.appSessionModels.filter().uuidEqualTo(sessionId).findFirst();
      if (model == null) {
        return Result.failure(NotFoundFailure('AppSession $sessionId not found.'));
      }
      model.endTime = endTime;
      await _isar.writeTxn(() => _isar.appSessionModels.put(model));
      return Result.success(null);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to end app session: $e'));
    }
  }

  @override
  Future<Result<List<AppSession>>> getSessionsSince(DateTime since) async {
    try {
      final models =
          await _isar.appSessionModels.filter().startTimeGreaterThan(since).findAll();
      return Result.success(models.map(AppSessionMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load app sessions: $e'));
    }
  }

  @override
  Future<Result<OperatorState>> recordOperatorState(OperatorState state) async {
    try {
      final model = OperatorStateMapper.toModel(state);
      await _isar.writeTxn(() => _isar.operatorStateModels.put(model));
      return Result.success(state);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to record operator state: $e'));
    }
  }

  @override
  Future<Result<OperatorState?>> getCurrentOperatorState() async {
    try {
      final model =
          await _isar.operatorStateModels.where().sortByStartTimeDesc().findFirst();
      if (model == null) {
        return Result.success(null);
      }
      return Result.success(OperatorStateMapper.toEntity(model));
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load current operator state: $e'));
    }
  }

  @override
  Future<Result<DriftEvent>> recordDriftEvent(DriftEvent event) async {
    try {
      final model = DriftEventMapper.toModel(event);
      await _isar.writeTxn(() => _isar.driftEventModels.put(model));
      return Result.success(event);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to record drift event: $e'));
    }
  }

  @override
  Future<Result<List<DriftEvent>>> getDriftEventsSince(DateTime since) async {
    try {
      final models =
          await _isar.driftEventModels.filter().timestampGreaterThan(since).findAll();
      return Result.success(models.map(DriftEventMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load drift events: $e'));
    }
  }

  @override
  Future<Result<int>> getTodayMinutesForCategory(AppCategory category) async {
    try {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final categoryModel = AppCategoryModel.values[category.index];
      final sessions = await _isar.appSessionModels
          .filter()
          .categoryEqualTo(categoryModel)
          .startTimeGreaterThan(startOfDay)
          .findAll();

      var totalSeconds = 0;
      for (final session in sessions) {
        final end = session.endTime ?? DateTime.now();
        totalSeconds += end.difference(session.startTime).inSeconds;
      }
      return Result.success(totalSeconds ~/ 60);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to compute today minutes: $e'));
    }
  }
}
