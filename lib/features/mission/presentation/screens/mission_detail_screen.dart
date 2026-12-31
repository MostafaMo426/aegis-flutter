import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/aegis_colors.dart';
import '../../../../shared/widgets/list_row.dart';
import '../../domain/entities/mission.dart';
import '../../domain/entities/objective.dart';
import '../../domain/services/mission_guardian_engine.dart';
import '../providers/mission_providers.dart';

class MissionDetailScreen extends ConsumerWidget {
  const MissionDetailScreen({required this.missionId, super.key});

  final String missionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final missionsAsync = ref.watch(missionListProvider);
    final objectivesAsync = ref.watch(objectivesForMissionProvider(missionId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mission'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete Mission',
            onPressed: () => _confirmDelete(context, ref),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddObjectiveSheet(context, ref),
        child: const Icon(Icons.add),
      ),
      body: missionsAsync.when(
        data: (missions) {
          final mission = missions.where((m) => m.id == missionId).firstOrNull;
          if (mission == null) {
            return const Center(child: Text('Mission not found.'));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(mission.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              if (mission.description.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(mission.description, style: const TextStyle(color: AegisColors.textSecondary)),
              ],
              const SizedBox(height: 16),
              _buildGuardianCard(mission),
              const SizedBox(height: 24),
              const SectionHeader('Objectives'),
              objectivesAsync.when(
                data: (objectives) {
                  if (objectives.isEmpty) {
                    return const EmptyState(message: 'No objectives yet for this mission.');
                  }
                  return Column(
                    children: [
                      for (final objective in objectives)
                        _ObjectiveCard(objective: objective),
                    ],
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Text('Failed to load objectives: $e'),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Failed to load mission: $e')),
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AegisColors.surfaceCard,
        title: const Text('Delete this Mission?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.of(dialogContext).pop();
              await ref.read(missionListProvider.notifier).deleteMission(missionId);
              if (context.mounted) context.pop();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showAddObjectiveSheet(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AegisColors.surfaceCard,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('New Objective', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              TextField(
                controller: titleController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final title = titleController.text;
                  if (title.trim().isEmpty) return;
                  await ref
                      .read(createObjectiveProvider)
                      .call(missionId: missionId, title: title);
                  ref.invalidate(objectivesForMissionProvider(missionId));
                  if (sheetContext.mounted) Navigator.of(sheetContext).pop();
                },
                child: const Text('Create'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGuardianCard(Mission mission) {
    const engine = MissionGuardianEngine();
    final result = engine.evaluate(mission);

    final Color color;
    switch (result.severity) {
      case MissionSeverity.onTrack:
        color = AegisColors.green400;
      case MissionSeverity.atRisk:
        color = AegisColors.amber400;
      case MissionSeverity.critical:
        color = AegisColors.red400;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AegisColors.surfaceCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AegisColors.borderSubtle),
      ),
      child: Row(
        children: [
          Icon(Icons.shield_outlined, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'MISSION GUARDIAN',
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 1.2,
                    color: AegisColors.textTertiary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(result.summary, style: const TextStyle(color: AegisColors.textPrimary, fontSize: 13)),
              ],
            ),
          ),
          StatusPill(label: _severityLabel(result.severity), color: color),
        ],
      ),
    );
  }

  String _severityLabel(MissionSeverity severity) {
    switch (severity) {
      case MissionSeverity.onTrack:
        return 'On Track';
      case MissionSeverity.atRisk:
        return 'At Risk';
      case MissionSeverity.critical:
        return 'Critical';
    }
  }
}

/// One Objective's card: its own TaskAction checklist, an inline "add
/// action" affordance, and real checkbox completion -- the three pieces
/// the prior Build Readiness Report flagged as fully wired on the
/// data/provider side but entirely absent from the UI.
class _ObjectiveCard extends ConsumerStatefulWidget {
  const _ObjectiveCard({required this.objective});

  final Objective objective;

  @override
  ConsumerState<_ObjectiveCard> createState() => _ObjectiveCardState();
}

class _ObjectiveCardState extends ConsumerState<_ObjectiveCard> {
  final _actionController = TextEditingController();
  bool _addingAction = false;

  @override
  void dispose() {
    _actionController.dispose();
    super.dispose();
  }

  Future<void> _addAction() async {
    final title = _actionController.text;
    if (title.trim().isEmpty) return;
    await ref.read(createTaskActionProvider).call(objectiveId: widget.objective.id, title: title);
    _actionController.clear();
    ref.invalidate(taskActionsForObjectiveProvider(widget.objective.id));
    setState(() => _addingAction = false);
  }

  Future<void> _toggleAction(String actionId) async {
    await ref.read(toggleTaskActionDoneProvider).call(actionId);
    ref.invalidate(taskActionsForObjectiveProvider(widget.objective.id));
  }

  @override
  Widget build(BuildContext context) {
    final actionsAsync = ref.watch(taskActionsForObjectiveProvider(widget.objective.id));

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AegisColors.surfaceCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AegisColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.objective.title,
            style: const TextStyle(color: AegisColors.textPrimary, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          actionsAsync.when(
            data: (actions) {
              if (actions.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    'No actions yet.',
                    style: TextStyle(color: AegisColors.textTertiary, fontSize: 12),
                  ),
                );
              }
              return Column(
                children: [
                  for (final action in actions)
                    InkWell(
                      onTap: () => _toggleAction(action.id),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Icon(
                              action.done ? Icons.check_circle : Icons.circle_outlined,
                              size: 18,
                              color: action.done ? AegisColors.green400 : AegisColors.textTertiary,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                action.title,
                                style: TextStyle(
                                  color: action.done
                                      ? AegisColors.textTertiary
                                      : AegisColors.textPrimary,
                                  decoration: action.done ? TextDecoration.lineThrough : null,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: SizedBox(
                height: 14,
                width: 14,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
            error: (e, _) => Text('Failed to load actions: $e', style: const TextStyle(fontSize: 11)),
          ),
          const SizedBox(height: 4),
          if (_addingAction)
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _actionController,
                    autofocus: true,
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      isDense: true,
                      hintText: 'Action title',
                    ),
                    onSubmitted: (_) => _addAction(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.check, size: 18),
                  onPressed: _addAction,
                ),
              ],
            )
          else
            TextButton.icon(
              onPressed: () => setState(() => _addingAction = true),
              icon: const Icon(Icons.add, size: 16),
              label: const Text('Add action', style: TextStyle(fontSize: 12)),
            ),
        ],
      ),
    );
  }
}
