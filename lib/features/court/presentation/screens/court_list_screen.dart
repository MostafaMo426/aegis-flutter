import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/widgets/court_verdict_presentation.dart';
import '../../../../shared/widgets/list_row.dart';
import '../providers/court_providers.dart';

class CourtListScreen extends ConsumerWidget {
  const CourtListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final casesAsync = ref.watch(courtCaseListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Internal Court')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/court/new'),
        child: const Icon(Icons.add),
      ),
      body: casesAsync.when(
        data: (cases) {
          if (cases.isEmpty) {
            return EmptyState(
              message: 'No court cases yet.',
              actionLabel: 'Bring a claim to Court',
              onAction: () => context.push('/court/new'),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cases.length,
            itemBuilder: (context, index) {
              final courtCase = cases[index];
              return ListRow(
                title: '"${courtCase.claim}"',
                subtitle: courtCase.isResolved
                    ? 'Confidence: ${((courtCase.confidence ?? 0) * 100).round()}%'
                    : 'Awaiting evidence',
                trailing: courtCase.verdict == null
                    ? null
                    : StatusPill(
                        label: CourtVerdictPresentation.label(courtCase.verdict!),
                        color: CourtVerdictPresentation.color(courtCase.verdict!),
                      ),
                onTap: () => context.push('/court/${courtCase.id}'),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Failed to load cases: $e')),
      ),
    );
  }
}
