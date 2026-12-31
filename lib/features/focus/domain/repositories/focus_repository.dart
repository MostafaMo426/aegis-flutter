import '../../../../core/error/result.dart';
import '../entities/focus_session.dart';

abstract interface class FocusRepository {
  Future<Result<FocusSession>> startSession({
    required FocusLockMode lockMode,
    String? missionId,
  });

  Future<Result<FocusSession>> endSession(String sessionId, {required bool completed});

  Future<Result<FocusSession?>> getActiveSession();

  Future<Result<List<FocusSession>>> getRecentSessions({int limit = 10});
}
