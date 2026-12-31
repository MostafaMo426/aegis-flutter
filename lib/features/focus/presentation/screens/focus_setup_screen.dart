import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/aegis_colors.dart';
import '../../../../shared/widgets/list_row.dart';
import '../../domain/entities/focus_session.dart';
import '../providers/focus_providers.dart';

/// UI/UX Specification §5's `/operator/focus` screen: FocusSession history
/// plus a "Start Focus Session" form. The Hard Mode option is only
/// rendered if Advanced Mode is active -- per the "physically absent, not
/// disabled" principle already used for the playstore/sideload flavor
/// split -- and since isAdvancedModeActiveProvider is always false in this
/// build, that option never appears here at all right now, by design.
class FocusSetupScreen extends ConsumerStatefulWidget {
  const FocusSetupScreen({super.key});

  @override
  ConsumerState<FocusSetupScreen> createState() => _FocusSetupScreenState();
}

class _FocusSetupScreenState extends ConsumerState<FocusSetupScreen> {
  FocusLockMode _selectedMode = FocusLockMode.soft;

  @override
  Widget build(BuildContext context) {
    final activeAsync = ref.watch(activeFocusSessionProvider);
    final recentAsync = ref.watch(recentFocusSessionsProvider);
    final isAdvancedModeActive = ref.watch(isAdvancedModeActiveProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Focus')),
      body: activeAsync.when(
        data: (active) {
          if (active != null) {
            // Redirect straight to the immersive screen if a session is
            // already running -- e.g. the user backed out accidentally.
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) context.push('/focus/active');
            });
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const SectionHeader('Start a Focus Session'),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AegisColors.surfaceCard,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AegisColors.borderSubtle),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    RadioGroup<FocusLockMode>(
                      groupValue: _selectedMode,
                      onChanged: (v) => setState(() => _selectedMode = v!),
                      child: Column(
                        children: [
                          const RadioListTile<FocusLockMode>(
                            value: FocusLockMode.soft,
                            title: Text('Soft Mode'),
                            subtitle: Text('A gentle timer, no enforcement.'),
                          ),
                          const RadioListTile<FocusLockMode>(
                            value: FocusLockMode.operatorMode,
                            title: Text('Operator Mode'),
                            subtitle: Text('Self-reported focus, no OS enforcement.'),
                          ),
                          if (isAdvancedModeActive)
                            const RadioListTile<FocusLockMode>(
                              value: FocusLockMode.hard,
                              title: Text('Hard Mode'),
                              subtitle: Text('Actually blocks other apps during the session.'),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () async {
                        await ref
                            .read(activeFocusSessionProvider.notifier)
                            .start(lockMode: _selectedMode);
                        if (context.mounted) context.push('/focus/active');
                      },
                      child: const Text('Start Focus Session'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const SectionHeader('Recent Sessions'),
              recentAsync.when(
                data: (sessions) {
                  if (sessions.isEmpty) {
                    return const EmptyState(message: 'No focus sessions yet.');
                  }
                  return Column(
                    children: [
                      for (final session in sessions)
                        ListRow(
                          title: _lockModeLabel(session.lockMode),
                          subtitle:
                              '${session.elapsed.inMinutes}m -- ${session.completed ? "completed" : "ended early"}',
                        ),
                    ],
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Text('Failed to load sessions: $e'),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Failed to load focus state: $e')),
      ),
    );
  }

  String _lockModeLabel(FocusLockMode mode) {
    switch (mode) {
      case FocusLockMode.off:
        return 'Off';
      case FocusLockMode.soft:
        return 'Soft Mode';
      case FocusLockMode.operatorMode:
        return 'Operator Mode';
      case FocusLockMode.hard:
        return 'Hard Mode';
    }
  }
}
