import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/events/event_bus_provider.dart';
import '../../../../core/providers/isar_provider.dart';
import '../../data/repositories/isar_mission_repository.dart';
import '../../data/repositories/isar_task_action_repository.dart';
import '../../domain/entities/mission.dart';
import '../../domain/entities/objective.dart';
import '../../domain/repositories/mission_repository.dart';
import '../../domain/repositories/task_action_repository.dart';
import '../../domain/usecases/mission_usecases.dart';
import '../../domain/usecases/objective_usecases.dart';

// --- Repository providers -----------------------------------------------

final missionRepositoryProvider = Provider<MissionRepository>((ref) {
  return IsarMissionRepository(ref.watch(isarProvider));
});

final taskActionRepositoryProvider = Provider<TaskActionRepository>((ref) {
  return IsarTaskActionRepository(ref.watch(isarProvider));
});

// --- Use case providers ---------------------------------------------------

final getActiveMissionsProvider = Provider<GetActiveMissions>((ref) {
  return GetActiveMissions(ref.watch(missionRepositoryProvider));
});

final createMissionProvider = Provider<CreateMission>((ref) {
  return CreateMission(ref.watch(missionRepositoryProvider));
});

final completeMissionProvider = Provider<CompleteMission>((ref) {
  return CompleteMission(ref.watch(missionRepositoryProvider), ref.watch(domainEventBusProvider));
});

final abandonMissionProvider = Provider<AbandonMission>((ref) {
  return AbandonMission(ref.watch(missionRepositoryProvider));
});

final deleteMissionProvider = Provider<DeleteMission>((ref) {
  return DeleteMission(ref.watch(missionRepositoryProvider));
});

final createObjectiveProvider = Provider<CreateObjective>((ref) {
  return CreateObjective(ref.watch(missionRepositoryProvider));
});

final createTaskActionProvider = Provider<CreateTaskAction>((ref) {
  return CreateTaskAction(ref.watch(taskActionRepositoryProvider));
});

final toggleTaskActionDoneProvider = Provider<ToggleTaskActionDone>((ref) {
  return ToggleTaskActionDone(ref.watch(taskActionRepositoryProvider));
});

final getActionsDueTodayProvider = Provider<GetActionsDueToday>((ref) {
  return GetActionsDueToday(ref.watch(taskActionRepositoryProvider));
});

// --- Screen state -----------------------------------------------------

/// AsyncNotifier backing the Mission list screen. Screens depend only on
/// this and on the use case providers above -- never on a repository or
/// Isar directly, per the Clean Architecture Spec's presentation-layer rule.
class MissionListNotifier extends AsyncNotifier<List<Mission>> {
  @override
  Future<List<Mission>> build() async {
    final result = await ref.read(getActiveMissionsProvider).call();
    return result.when(success: (missions) => missions, failure: (f) => throw f);
  }

  Future<void> createMission(String title, {String description = ''}) async {
    final result = await ref
        .read(createMissionProvider)
        .call(title: title, description: description);
    result.when(
      success: (_) => ref.invalidateSelf(),
      failure: (f) => throw f,
    );
  }

  Future<void> completeMission(String id) async {
    final result = await ref.read(completeMissionProvider).call(id);
    result.when(success: (_) => ref.invalidateSelf(), failure: (f) => throw f);
  }

  Future<void> abandonMission(String id) async {
    final result = await ref.read(abandonMissionProvider).call(id);
    result.when(success: (_) => ref.invalidateSelf(), failure: (f) => throw f);
  }

  Future<void> deleteMission(String id) async {
    final result = await ref.read(deleteMissionProvider).call(id);
    result.when(success: (_) => ref.invalidateSelf(), failure: (f) => throw f);
  }
}

final missionListProvider = AsyncNotifierProvider<MissionListNotifier, List<Mission>>(
  MissionListNotifier.new,
);

/// Family provider for a single Mission's Objectives -- fetched by id
/// rather than as part of the whole-list state above.
final objectivesForMissionProvider =
    FutureProvider.family<List<Objective>, String>((ref, missionId) async {
  final result = await ref.read(missionRepositoryProvider).getObjectivesForMission(missionId);
  return result.when(success: (objectives) => objectives, failure: (f) => throw f);
});

/// Family provider for a single Objective's TaskActions.
final taskActionsForObjectiveProvider =
    FutureProvider.family<List<TaskAction>, String>((ref, objectiveId) async {
  final result = await ref.read(taskActionRepositoryProvider).getForObjective(objectiveId);
  return result.when(success: (actions) => actions, failure: (f) => throw f);
});
