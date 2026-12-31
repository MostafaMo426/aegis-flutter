import 'package:uuid/uuid.dart';

import '../../../../core/error/result.dart';
import '../../../../core/events/domain_event_bus.dart';
import '../entities/mission.dart';
import '../repositories/mission_repository.dart';

const _uuid = Uuid();

/// Every use case has one public method (`call`), takes its dependencies
/// through the constructor (resolved via Riverpod providers, never
/// constructed inline by a screen), and returns a Result — per the Clean
/// Architecture Specification §7.
class GetActiveMissions {
  const GetActiveMissions(this._repository);

  final MissionRepository _repository;

  Future<Result<List<Mission>>> call() async {
    final result = await _repository.getAll();
    return result.map(
      (missions) => missions.where((m) => m.status == MissionStatus.active).toList()
        ..sort((a, b) => b.priority.compareTo(a.priority)),
    );
  }
}

class CreateMission {
  const CreateMission(this._repository);

  final MissionRepository _repository;

  Future<Result<Mission>> call({
    required String title,
    String description = '',
    int priority = 0,
    DateTime? startDate,
    DateTime? targetDate,
    String category = '',
  }) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      return Result.failure(const ValidationFailure('Mission title cannot be empty.'));
    }

    final now = DateTime.now();
    final mission = Mission(
      id: _uuid.v4(),
      title: trimmedTitle,
      description: description.trim(),
      status: MissionStatus.active,
      priority: priority,
      startDate: startDate,
      targetDate: targetDate,
      category: category,
      createdAt: now,
      updatedAt: now,
    );

    return _repository.create(mission);
  }
}

class CompleteMission {
  const CompleteMission(this._repository, this._eventBus);

  final MissionRepository _repository;
  final DomainEventBus _eventBus;

  Future<Result<Mission>> call(String missionId) async {
    final existing = await _repository.getById(missionId);
    if (existing.isFailure) {
      return Result.failure(existing.failure);
    }
    final updated = existing.data.copyWith(
      status: MissionStatus.completed,
      updatedAt: DateTime.now(),
    );
    final result = await _repository.update(updated);
    if (result.isSuccess) {
      _eventBus.publish(MissionCompletedEvent(missionId));
    }
    return result;
  }
}

class AbandonMission {
  const AbandonMission(this._repository);

  final MissionRepository _repository;

  Future<Result<Mission>> call(String missionId) async {
    final existing = await _repository.getById(missionId);
    if (existing.isFailure) {
      return Result.failure(existing.failure);
    }
    final updated = existing.data.copyWith(
      status: MissionStatus.abandoned,
      updatedAt: DateTime.now(),
    );
    return _repository.update(updated);
  }
}

class DeleteMission {
  const DeleteMission(this._repository);

  final MissionRepository _repository;

  Future<Result<void>> call(String missionId) {
    return _repository.delete(missionId);
  }
}
