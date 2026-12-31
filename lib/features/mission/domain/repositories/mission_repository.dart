import '../../../../core/error/result.dart';
import '../entities/mission.dart';
import '../entities/objective.dart';

/// Abstract contract only — per Clean Architecture Spec §3. Domain code
/// (use cases) depends on this interface, never on the Isar-backed
/// implementation in data/repositories/.
abstract interface class MissionRepository {
  Future<Result<List<Mission>>> getAll();

  Future<Result<Mission>> getById(String id);

  Future<Result<Mission>> create(Mission mission);

  Future<Result<Mission>> update(Mission mission);

  Future<Result<void>> delete(String id);

  Future<Result<List<Objective>>> getObjectivesForMission(String missionId);

  Future<Result<Objective>> createObjective(Objective objective);

  Future<Result<Objective>> updateObjective(Objective objective);
}
