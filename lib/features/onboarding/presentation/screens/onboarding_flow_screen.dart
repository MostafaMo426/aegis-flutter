import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/aegis_colors.dart';
import '../../../awareness/presentation/providers/awareness_providers.dart';
import '../../../identity/presentation/providers/identity_providers.dart';
import '../../../mission/presentation/providers/mission_providers.dart';
import '../../../settings/presentation/providers/settings_providers.dart';
import '../providers/onboarding_completion_notifier.dart';
import '../providers/onboarding_providers.dart';
import 'onboarding_step_scaffold.dart';

/// The full 5-step onboarding sequence -- Navigation Spec §11: Welcome ->
/// Notifications -> Usage Access -> Battery -> Identity/Mission setup ->
/// Dashboard handoff. Implemented as one screen managing step state via
/// onboardingStepProvider, rather than five separate GoRouter routes,
/// since none of these steps need independent deep-linkability or their
/// own back-stack entries -- they're a single linear flow by design.
class OnboardingFlowScreen extends ConsumerWidget {
  const OnboardingFlowScreen({super.key});

  static const _totalSteps = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step = ref.watch(onboardingStepProvider);

    switch (step) {
      case 0:
        return const _WelcomeStep(totalSteps: _totalSteps);
      case 1:
        return const _NotificationsStep(totalSteps: _totalSteps);
      case 2:
        return const _UsageAccessStep(totalSteps: _totalSteps);
      case 3:
        return const _BatteryStep(totalSteps: _totalSteps);
      case 4:
        return const _IdentitySetupStep(totalSteps: _totalSteps);
      default:
        return const _WelcomeStep(totalSteps: _totalSteps);
    }
  }
}

class _WelcomeStep extends ConsumerWidget {
  const _WelcomeStep({required this.totalSteps});

  final int totalSteps;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return OnboardingStepScaffold(
      stepIndex: 0,
      totalSteps: totalSteps,
      title: 'Welcome to AEGIS',
      body: const Text(
        'Discipline is choosing between what you want now and what you want most.\n\n'
        'AEGIS is a personal operating system: it tracks what you actually do, '
        'not just what you say you will do, and helps you close the gap between '
        'today and who you are becoming.',
        style: TextStyle(color: AegisColors.textSecondary, fontSize: 15, height: 1.5),
      ),
      primaryLabel: 'Get Started',
      onPrimaryPressed: () => ref.read(onboardingStepProvider.notifier).next(),
    );
  }
}

class _NotificationsStep extends ConsumerWidget {
  const _NotificationsStep({required this.totalSteps});

  final int totalSteps;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return OnboardingStepScaffold(
      stepIndex: 1,
      totalSteps: totalSteps,
      title: 'Notifications',
      body: const Text(
        'AEGIS uses notifications sparingly -- for mission reminders and '
        'awareness prompts you actually asked for, never generic engagement bait.',
        style: TextStyle(color: AegisColors.textSecondary, fontSize: 15, height: 1.5),
      ),
      primaryLabel: 'Allow Notifications',
      onPrimaryPressed: () async {
        await ref.read(permissionChannelProvider).requestNotificationPermission();
        ref.read(onboardingStepProvider.notifier).next();
      },
      secondaryLabel: 'Skip for now',
      onSecondaryPressed: () => ref.read(onboardingStepProvider.notifier).next(),
    );
  }
}

class _UsageAccessStep extends ConsumerWidget {
  const _UsageAccessStep({required this.totalSteps});

  final int totalSteps;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return OnboardingStepScaffold(
      stepIndex: 2,
      totalSteps: totalSteps,
      title: 'Usage Access',
      body: const Text(
        'This is the one permission AEGIS genuinely needs: it lets the app see '
        'which apps you use and for how long, so your Dashboard reflects real '
        'behavior, not just what you type in.\n\n'
        'You will be taken to a system settings screen -- find AEGIS in the '
        'list and turn it on, then come back.',
        style: TextStyle(color: AegisColors.textSecondary, fontSize: 15, height: 1.5),
      ),
      primaryLabel: 'Open Usage Access Settings',
      onPrimaryPressed: () async {
        await ref.read(usageStatsChannelProvider).openUsageAccessSettings();
      },
      secondaryLabel: 'Continue',
      onSecondaryPressed: () => ref.read(onboardingStepProvider.notifier).next(),
    );
  }
}

class _BatteryStep extends ConsumerWidget {
  const _BatteryStep({required this.totalSteps});

  final int totalSteps;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return OnboardingStepScaffold(
      stepIndex: 3,
      totalSteps: totalSteps,
      title: 'Battery Optimization',
      body: const Text(
        'Some phones aggressively stop background monitoring to save battery. '
        'Exempting AEGIS improves reliability -- it does not guarantee it; '
        'some manufacturers override this regardless.',
        style: TextStyle(color: AegisColors.textSecondary, fontSize: 15, height: 1.5),
      ),
      primaryLabel: 'Exempt AEGIS',
      onPrimaryPressed: () async {
        await ref.read(permissionChannelProvider).requestIgnoreBatteryOptimizations();
        ref.read(onboardingStepProvider.notifier).next();
      },
      secondaryLabel: 'Skip for now',
      onSecondaryPressed: () => ref.read(onboardingStepProvider.notifier).next(),
    );
  }
}

class _IdentitySetupStep extends ConsumerStatefulWidget {
  const _IdentitySetupStep({required this.totalSteps});

  final int totalSteps;

  @override
  ConsumerState<_IdentitySetupStep> createState() => _IdentitySetupStepState();
}

class _IdentitySetupStepState extends ConsumerState<_IdentitySetupStep> {
  final _missionStatementController = TextEditingController();
  final _firstMissionController = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _missionStatementController.dispose();
    _firstMissionController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    setState(() => _saving = true);
    try {
      if (_missionStatementController.text.trim().isNotEmpty) {
        await ref.read(alterEgoProvider.notifier).save(
              name: 'Operator',
              missionStatement: _missionStatementController.text.trim(),
              values: const [],
            );
      }
      if (_firstMissionController.text.trim().isNotEmpty) {
        await ref
            .read(missionListProvider.notifier)
            .createMission(_firstMissionController.text.trim());
      }
      await ref.read(onboardingCompletionNotifierProvider).markComplete();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingStepScaffold(
      stepIndex: 4,
      totalSteps: widget.totalSteps,
      title: 'Who are you becoming?',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'A short mission statement, and your first real Mission. '
              'You can change both anytime.',
              style: TextStyle(color: AegisColors.textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _missionStatementController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Mission statement (optional)'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _firstMissionController,
              decoration: const InputDecoration(
                labelText: 'Your first Mission',
                hintText: 'e.g. "Finish the certification"',
              ),
            ),
          ],
        ),
      ),
      primaryLabel: _saving ? 'Saving...' : 'Enter AEGIS',
      onPrimaryPressed: _saving ? () {} : _finish,
    );
  }
}
