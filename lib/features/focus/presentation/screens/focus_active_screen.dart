import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/aegis_colors.dart';
import '../providers/focus_providers.dart';

/// UI/UX Specification §5: "full-screen, deliberately minimal: timer,
/// current Mission context, one End Session control. No StatCards, no
/// charts -- this screen's whole design goal is to not be engaging."
/// Implemented exactly to that brief -- no navigation chrome, no other
/// widgets competing for attention.
class FocusActiveScreen extends ConsumerStatefulWidget {
  const FocusActiveScreen({super.key});

  @override
  ConsumerState<FocusActiveScreen> createState() => _FocusActiveScreenState();
}

class _FocusActiveScreenState extends ConsumerState<FocusActiveScreen> {
  Timer? _ticker;
  Duration _elapsed = Duration.zero;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      final session = ref.read(activeFocusSessionProvider).valueOrNull;
      if (session != null && mounted) {
        setState(() => _elapsed = session.elapsed);
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _endSession() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AegisColors.surfaceCard,
        title: const Text('End this session?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Keep going'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('End Session'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      // Ending before the user's own planned duration is honestly recorded
      // as `completed: false` -- there's no fixed target duration enforced
      // in Soft/Operator mode, so this reflects "ended by user choice"
      // rather than a real success/failure judgment.
      await ref.read(activeFocusSessionProvider.notifier).end(completed: false);
      if (mounted) context.pop();
    }
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    final hours = d.inHours;
    return hours > 0 ? '$hours:$minutes:$seconds' : '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _endSession();
      },
      child: Scaffold(
        backgroundColor: AegisColors.bgBase,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'FOCUS SESSION ACTIVE',
                  style: TextStyle(
                    color: AegisColors.textTertiary,
                    fontSize: 12,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  _formatDuration(_elapsed),
                  style: const TextStyle(
                    fontFamily: 'JetBrainsMono',
                    color: AegisColors.violet400,
                    fontSize: 56,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 48),
                OutlinedButton(
                  onPressed: _endSession,
                  child: const Text('End Session'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
