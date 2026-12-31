import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../awareness/domain/entities/awareness_entities.dart';
import '../../../awareness/presentation/providers/awareness_providers.dart';
import '../../../mission/domain/entities/mission.dart';
import '../../../mission/presentation/providers/mission_providers.dart';
import '../../../../services/monitoring/mission_status_rollup.dart';

/// Combines Mission and Awareness state via the real Decision 13 rollup --
/// deliberately owned by the Dashboard feature rather than by either
/// Mission or Awareness, since Dashboard is the one place already
/// established (by the module dependency audit) as legitimately depending
/// on both. Placing this here avoids re-introducing the exact kind of
/// cross-feature coupling that was just removed from services/rule_engine
/// and services/monitoring/app_session_sync_service.dart.
///
/// Honest scoping, disclosed rather than glossed over: `activityLinkedToMission`
/// (Decision 13's distinction between "On Mission" and generic "Focus
/// Session") requires knowing whether the *specific* current activity is
/// tied to a *specific* active Mission -- that needs AppCategoryOverride's
/// MissionContext scope or a MissionSkillRequirement link, neither of
/// which exists in this codebase. Rather than fabricate that linkage,
/// this always passes `false`, meaning the rollup will report "Focus
/// Session" rather than "On Mission" even during genuine mission-category
/// work -- a conservative, honest simplification, not a guess dressed up
/// as certainty.
///
/// NOTE: `Mission.status` (active/completed/abandoned, in mission.dart)
/// and this file's `MissionStatusBadge` (onMission/focusSession/recovery/
/// missionDrift/unassigned, in mission_status_rollup.dart) are two
/// genuinely different concepts that happened to share the name
/// `MissionStatus` until this exact file needed to import both at once,
/// surfacing the collision as a real compile error. `MissionStatusBadge`
/// is the rollup's corrected name from here forward.
final missionStatusProvider = FutureProvider<MissionStatusResult>((ref) async {
  final operatorState = await ref.watch(currentOperatorStateProvider.future);
  final missions = await ref.watch(missionListProvider.future);

  final hasActiveMission = missions.any((m) => m.status == MissionStatus.active);
  const rollup = MissionStatusRollup();

  return rollup.resolve(
    operatorState: operatorState?.state ?? OperatorStateType.idle,
    hasActiveMission: hasActiveMission,
    activityLinkedToMission: false,
  );
});
