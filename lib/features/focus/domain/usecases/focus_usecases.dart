import '../../../../core/error/result.dart';
import '../../../../core/events/domain_event_bus.dart';
import '../entities/focus_session.dart';
import '../repositories/focus_repository.dart';

/// Clean Architecture Spec §7 names this exact refusal: "an explicit test
/// proving it refuses lockMode: Hard when monitoringMode != Advanced, not
/// just an implementation that happens to do so." [isAdvancedModeActive]
/// is threaded through explicitly by the caller (never guessed at here)
/// and is always false in this build, since Advanced Mode/Accessibility
/// doesn't exist yet (Decision 10, Implementation Blueprint Layer 13) --
/// but the refusal below is real and will hold the day a caller does pass
/// true, not a check written against a value that structurally can't occur.
class StartFocusSession {
  const StartFocusSession(this._repository);

  final FocusRepository _repository;

  Future<Result<FocusSession>> call({
    required FocusLockMode lockMode,
    required bool isAdvancedModeActive,
    String? missionId,
  }) async {
    if (lockMode == FocusLockMode.off) {
      return Result.failure(const ValidationFailure('A focus session needs a real lock mode.'));
    }

    if (lockMode == FocusLockMode.hard && !isAdvancedModeActive) {
      return Result.failure(
        const ValidationFailure(
          'Hard Mode requires Advanced Mode, which is not enabled on this build.',
        ),
      );
    }

    final existingActive = await _repository.getActiveSession();
    if (existingActive.isSuccess && existingActive.data != null) {
      return Result.failure(const ValidationFailure('A focus session is already active.'));
    }

    return _repository.startSession(lockMode: lockMode, missionId: missionId);
  }
}

class EndFocusSession {
  const EndFocusSession(this._repository, this._eventBus);

  final FocusRepository _repository;
  final DomainEventBus _eventBus;

  Future<Result<FocusSession>> call(String sessionId, {required bool completed}) async {
    final result = await _repository.endSession(sessionId, completed: completed);
    if (result.isSuccess) {
      _eventBus.publish(FocusSessionEndedEvent(sessionId, completed: completed));
    }
    return result;
  }
}

class GetActiveFocusSession {
  const GetActiveFocusSession(this._repository);

  final FocusRepository _repository;

  Future<Result<FocusSession?>> call() => _repository.getActiveSession();
}

class GetRecentFocusSessions {
  const GetRecentFocusSessions(this._repository);

  final FocusRepository _repository;

  Future<Result<List<FocusSession>>> call({int limit = 10}) {
    return _repository.getRecentSessions(limit: limit);
  }
}
