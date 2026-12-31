import 'dart:async';

/// The lightweight pub/sub mechanism named in the Clean Architecture
/// Specification §11 -- a StreamController-backed broadcast bus. Publishing
/// happens only after the triggering use case's own repository write has
/// already succeeded, per that section's rule ("never before, so a failed
/// write never triggers a phantom downstream reaction").
sealed class DomainEvent {
  const DomainEvent();
}

class AppSessionRecordedEvent extends DomainEvent {
  const AppSessionRecordedEvent(this.sessionId);

  final String sessionId;
}

class OperatorStateChangedEvent extends DomainEvent {
  const OperatorStateChangedEvent(this.newStateId);

  final String newStateId;
}

class DriftEventDetectedEvent extends DomainEvent {
  const DriftEventDetectedEvent(this.driftEventId);

  final String driftEventId;
}

class MissionCompletedEvent extends DomainEvent {
  const MissionCompletedEvent(this.missionId);

  final String missionId;
}

class NonNegotiableViolatedEvent extends DomainEvent {
  const NonNegotiableViolatedEvent(this.nonNegotiableId);

  final String nonNegotiableId;
}

class FocusSessionEndedEvent extends DomainEvent {
  const FocusSessionEndedEvent(this.sessionId, {required this.completed});

  final String sessionId;
  final bool completed;
}

class CourtCaseResolvedEvent extends DomainEvent {
  const CourtCaseResolvedEvent(this.caseId);

  final String caseId;
}

/// A single broadcast stream shared app-wide via domainEventBusProvider in
/// event_bus_provider.dart. Subscribers filter the stream for the event
/// types they care about via `.whereType<T>()`, rather than the bus
/// exposing per-type sub-streams.
class DomainEventBus {
  final _controller = StreamController<DomainEvent>.broadcast();

  Stream<DomainEvent> get stream => _controller.stream;

  void publish(DomainEvent event) {
    if (!_controller.isClosed) {
      _controller.add(event);
    }
  }

  void dispose() {
    _controller.close();
  }
}
