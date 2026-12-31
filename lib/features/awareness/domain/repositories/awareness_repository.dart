import '../../../../core/error/result.dart';
import '../entities/awareness_entities.dart';

abstract interface class AwarenessRepository {
  Future<Result<AppSession>> startAppSession({
    required String packageName,
    required String appName,
    required AppCategory category,
  });

  /// Persists a fully-formed AppSession as-is -- used by
  /// AppSessionSyncService to reconstruct sessions from historical native
  /// events with their real start/end timestamps, as opposed to
  /// startAppSession above, which always stamps DateTime.now() and is
  /// meant only for a session beginning right now.
  Future<Result<AppSession>> recordSession(AppSession session);

  Future<Result<void>> endAppSession(String sessionId, DateTime endTime);

  Future<Result<List<AppSession>>> getSessionsSince(DateTime since);

  Future<Result<OperatorState>> recordOperatorState(OperatorState state);

  Future<Result<OperatorState?>> getCurrentOperatorState();

  Future<Result<DriftEvent>> recordDriftEvent(DriftEvent event);

  Future<Result<List<DriftEvent>>> getDriftEventsSince(DateTime since);

  Future<Result<int>> getTodayMinutesForCategory(AppCategory category);
}
