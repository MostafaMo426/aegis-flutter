import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/aegis_colors.dart';
import '../../../../shared/widgets/list_row.dart';
import '../../domain/entities/identity_entities.dart';
import '../providers/identity_providers.dart';

/// Per the UI/UX Specification §13/§3's hard styling rule: violation
/// history and streaks are NEVER rendered in red.400 or any alarm color,
/// even when a streak has just reset. This screen enforces that at the
/// widget level, not just as a convention.
class NonNegotiablesScreen extends ConsumerWidget {
  const NonNegotiablesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listAsync = ref.watch(nonNegotiableListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Non-Negotiables'),
        actions: [
          IconButton(
            icon: const Icon(Icons.badge_outlined),
            tooltip: 'AlterEgo',
            onPressed: () => context.push('/identity/alterego'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateSheet(context, ref),
        child: const Icon(Icons.add),
      ),
      body: listAsync.when(
        data: (items) {
          if (items.isEmpty) {
            return EmptyState(
              message: 'No standards defined yet.',
              actionLabel: 'Add a standard',
              onAction: () => _showCreateSheet(context, ref),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final nonNegotiable = items[index];
              final streakAsync = ref.watch(streakForNonNegotiableProvider(nonNegotiable));
              return ListRow(
                title: nonNegotiable.title,
                subtitle: nonNegotiable.category,
                trailing: streakAsync.when(
                  data: (days) => Text(
                    days == null ? '—' : '$days day${days == 1 ? '' : 's'}',
                    // Neutral text color always -- never red, regardless
                    // of how short the streak is.
                    style: const TextStyle(
                      color: AegisColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  loading: () => const SizedBox(
                    height: 14,
                    width: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  error: (_, __) => const Text('—'),
                ),
                onLongPress: () => _logViolation(context, ref, nonNegotiable),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Failed to load: $e')),
      ),
    );
  }

  void _logViolation(BuildContext context, WidgetRef ref, NonNegotiable nonNegotiable) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AegisColors.surfaceCard,
        title: const Text('Log honestly'),
        content: Text(
          'Record that "${nonNegotiable.title}" was not upheld today. '
          'This is logged as a fact, not scored as a failure.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              Navigator.of(dialogContext).pop();
              await ref.read(nonNegotiableListProvider.notifier).logViolation(nonNegotiable.id);
            },
            child: const Text('Log it'),
          ),
        ],
      ),
    );
  }

  void _showCreateSheet(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    final categoryController = TextEditingController();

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
              const Text('New Standard', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              TextField(
                controller: titleController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Title', hintText: 'e.g. "No Nicotine"'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: categoryController,
                decoration: const InputDecoration(labelText: 'Category', hintText: 'e.g. Relapse, Discipline'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (titleController.text.trim().isEmpty) return;
                  await ref.read(nonNegotiableListProvider.notifier).create(
                        title: titleController.text,
                        category: categoryController.text.trim().isEmpty
                            ? 'General'
                            : categoryController.text.trim(),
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
}
