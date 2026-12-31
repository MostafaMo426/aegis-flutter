import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/aegis_colors.dart';
import '../../../../shared/widgets/list_row.dart';
import '../providers/mission_providers.dart';

class MissionListScreen extends ConsumerWidget {
  const MissionListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final missionsAsync = ref.watch(missionListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Missions')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateMissionSheet(context, ref),
        child: const Icon(Icons.add),
      ),
      body: missionsAsync.when(
        data: (missions) {
          if (missions.isEmpty) {
            return EmptyState(
              message: 'No missions yet.',
              actionLabel: 'New Mission',
              onAction: () => _showCreateMissionSheet(context, ref),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: missions.length,
            itemBuilder: (context, index) {
              final mission = missions[index];
              return ListRow(
                title: mission.title,
                subtitle: mission.description.isEmpty ? null : mission.description,
                onTap: () => context.push('/mission/${mission.id}'),
                onLongPress: () => _showMissionActions(context, ref, mission.id),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text('Failed to load missions: $e', style: const TextStyle(color: AegisColors.red400)),
        ),
      ),
    );
  }

  void _showCreateMissionSheet(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();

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
              const Text('New Mission', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              TextField(
                controller: titleController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: 'Description (optional)'),
                maxLines: 2,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final title = titleController.text;
                  if (title.trim().isEmpty) return;
                  await ref.read(missionListProvider.notifier).createMission(
                        title,
                        description: descriptionController.text,
                      );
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

  void _showMissionActions(BuildContext context, WidgetRef ref, String missionId) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AegisColors.surfaceCard,
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.check_circle_outline, color: AegisColors.green400),
                title: const Text('Mark Complete'),
                onTap: () async {
                  Navigator.of(sheetContext).pop();
                  await ref.read(missionListProvider.notifier).completeMission(missionId);
                },
              ),
              ListTile(
                leading: const Icon(Icons.cancel_outlined, color: AegisColors.textSecondary),
                title: const Text('Abandon'),
                onTap: () async {
                  Navigator.of(sheetContext).pop();
                  await ref.read(missionListProvider.notifier).abandonMission(missionId);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
