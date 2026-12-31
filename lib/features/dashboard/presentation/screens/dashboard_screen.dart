import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/aegis_colors.dart';
import '../../../../shared/widgets/court_verdict_presentation.dart';
import '../../../../shared/widgets/list_row.dart';
import '../../../../shared/widgets/stat_card.dart';
import '../../../analytics/presentation/providers/analytics_providers.dart';
import '../../../awareness/domain/entities/awareness_entities.dart';
import '../../../awareness/presentation/providers/awareness_providers.dart';
import '../../../court/presentation/providers/court_providers.dart';
import '../../../mission/presentation/providers/mission_providers.dart';
import '../providers/dashboard_providers.dart';
import '../../../../services/monitoring/mission_status_rollup.dart';

/// The Dashboard -- per §0 of the UI/UX Specification, every number here
/// traces to a real approved entity. No Level/XP system exists anywhere in
/// this codebase. Mission/Drift/Recovery minutes now come from the real
/// AggregateBucket (Analytics Spec, Day-level, computed live per the
/// Smallest Possible MVP scope), not ad-hoc per-category queries.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final operatorStateAsync = ref.watch(currentOperatorStateProvider);
    final missionStatusAsync = ref.watch(missionStatusProvider);
    final todayBucketAsync = ref.watch(todayAggregateBucketProvider);
    final missionsAsync = ref.watch(missionListProvider);
    final courtCasesAsync = ref.watch(courtCaseListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('AEGIS')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHero(context, operatorStateAsync, missionStatusAsync),
          const SizedBox(height: 20),
          const SectionHeader('Overview'),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Mission Time',
                  value: todayBucketAsync.when(
                    data: (b) => '${b.missionMinutes}m',
                    loading: () => '—',
                    error: (_, __) => '—',
                  ),
                  valueColor: AegisColors.violet400,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  label: 'Drift Time',
                  value: todayBucketAsync.when(
                    data: (b) => '${b.driftMinutes}m',
                    loading: () => '—',
                    error: (_, __) => '—',
                  ),
                  valueColor: AegisColors.rose400,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          StatCard(
            label: 'Recovery Time',
            value: todayBucketAsync.when(
              data: (b) => '${b.recoveryMinutes}m',
              loading: () => '—',
              error: (_, __) => '—',
            ),
            valueColor: AegisColors.cyan400,
          ),
          const SizedBox(height: 24),
          const SectionHeader('Weekly Activity'),
          _buildWeeklyActivity(ref),
          const SizedBox(height: 24),
          SectionHeader(
            'Active Missions',
            trailing: TextButton(
              onPressed: () => context.push('/mission'),
              child: const Text('View all'),
            ),
          ),
          missionsAsync.when(
            data: (missions) {
              if (missions.isEmpty) {
                return EmptyState(
                  message: 'No missions yet.',
                  actionLabel: 'Create your first Mission',
                  onAction: () => context.push('/mission'),
                );
              }
              return Column(
                children: [
                  for (final mission in missions.take(3))
                    ListRow(
                      title: mission.title,
                      subtitle: mission.category.isEmpty ? null : mission.category,
                      onTap: () => context.push('/mission/${mission.id}'),
                    ),
                ],
              );
            },
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => EmptyState(message: 'Could not load missions: $e'),
          ),
          const SizedBox(height: 24),
          SectionHeader(
            'Internal Court',
            trailing: TextButton(
              onPressed: () => context.push('/court'),
              child: const Text('View all'),
            ),
          ),
          courtCasesAsync.when(
            data: (cases) {
              if (cases.isEmpty) {
                return EmptyState(
                  message: 'No court cases yet.',
                  actionLabel: 'Bring a claim to Court',
                  onAction: () => context.push('/court/new'),
                );
              }
              return Column(
                children: [
                  for (final courtCase in cases.take(3))
                    ListRow(
                      title: '"${courtCase.claim}"',
                      subtitle: courtCase.isResolved ? null : 'Awaiting evidence',
                          trailing: courtCase.verdict == null
                              ? null
                              : StatusPill(
                                  label: CourtVerdictPresentation.label(courtCase.verdict!),
                                  color: CourtVerdictPresentation.color(courtCase.verdict!),
                                ),
                      onTap: () => context.push('/court/${courtCase.id}'),
                    ),
                ],
              );
            },
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => EmptyState(message: 'Could not load court cases: $e'),
          ),
          const SizedBox(height: 24),
          const SectionHeader('Quick Actions'),
          OutlinedButton.icon(
            onPressed: () => context.push('/focus'),
            icon: const Icon(Icons.center_focus_strong_outlined),
            label: const Text('Start Focus Session'),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyActivity(WidgetRef ref) {
    final weeklyAsync = ref.watch(weeklyBucketsProvider);

    return weeklyAsync.when(
      data: (buckets) {
        if (buckets.isEmpty) {
          return const EmptyState(message: 'Not enough data yet.');
        }
        final maxMinutes = buckets
            .map((b) => b.missionMinutes)
            .fold<int>(1, (max, v) => v > max ? v : max);

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AegisColors.surfaceCard,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AegisColors.borderSubtle),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (final bucket in buckets)
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 18,
                      height: 60 * (bucket.missionMinutes / maxMinutes).clamp(0.05, 1.0),
                      decoration: BoxDecoration(
                        color: AegisColors.violet400,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _weekdayLabel(bucket.periodStart),
                      style: const TextStyle(color: AegisColors.textTertiary, fontSize: 10),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
      loading: () => const SizedBox(
        height: 80,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => EmptyState(message: 'Could not load weekly activity: $e'),
    );
  }

  String _weekdayLabel(DateTime date) {
    const labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return labels[date.weekday - 1];
  }

  Widget _buildHero(
    BuildContext context,
    AsyncValue<OperatorState?> operatorStateAsync,
    AsyncValue<MissionStatusResult> missionStatusAsync,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AegisColors.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AegisColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Stay focused. Stay disciplined. Become inevitable.',
            style: TextStyle(color: AegisColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 12),
          missionStatusAsync.when(
            data: (result) => Row(
              children: [
                Icon(_missionStatusIcon(result), color: AegisColors.violet400, size: 20),
                const SizedBox(width: 8),
                Text(
                  _missionStatusLabel(result),
                  style: const TextStyle(
                    color: AegisColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            loading: () => const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            error: (e, _) => Text(
              'Could not compute mission status: $e',
              style: const TextStyle(color: AegisColors.red400, fontSize: 13),
            ),
          ),
          const SizedBox(height: 4),
          operatorStateAsync.when(
            data: (state) => state == null
                ? const SizedBox.shrink()
                : Row(
                    children: [
                      Icon(_stateIcon(state.state), color: AegisColors.textTertiary, size: 14),
                      const SizedBox(width: 6),
                      Text(
                        _stateLabel(state.state),
                        style: const TextStyle(color: AegisColors.textTertiary, fontSize: 12),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${(state.confidence * 100).round()}% confidence',
                        style: const TextStyle(color: AegisColors.textTertiary, fontSize: 12),
                      ),
                    ],
                  ),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  String _missionStatusLabel(MissionStatusResult result) {
    if (result.isSleeping) return 'Sleeping';
    switch (result.status) {
      case MissionStatusBadge.onMission:
        return 'On Mission';
      case MissionStatusBadge.focusSession:
        return 'Focus Session';
      case MissionStatusBadge.recovery:
        return 'Recovery';
      case MissionStatusBadge.missionDrift:
        return 'Mission Drift';
      case MissionStatusBadge.unassigned:
      case null:
        return 'Unassigned';
    }
  }

  IconData _missionStatusIcon(MissionStatusResult result) {
    if (result.isSleeping) return Icons.bedtime_outlined;
    switch (result.status) {
      case MissionStatusBadge.onMission:
        return Icons.flag;
      case MissionStatusBadge.focusSession:
        return Icons.center_focus_strong;
      case MissionStatusBadge.recovery:
        return Icons.spa_outlined;
      case MissionStatusBadge.missionDrift:
        return Icons.warning_amber_outlined;
      case MissionStatusBadge.unassigned:
      case null:
        return Icons.help_outline;
    }
  }

  IconData _stateIcon(OperatorStateType? type) {
    switch (type) {
      case OperatorStateType.focused:
      case OperatorStateType.learning:
      case OperatorStateType.building:
        return Icons.center_focus_strong;
      case OperatorStateType.recovery:
        return Icons.spa_outlined;
      case OperatorStateType.drifting:
      case OperatorStateType.avoiding:
        return Icons.warning_amber_outlined;
      case OperatorStateType.idle:
        return Icons.pause_circle_outline;
      case OperatorStateType.sleeping:
        return Icons.bedtime_outlined;
      case null:
        return Icons.help_outline;
    }
  }

  String _stateLabel(OperatorStateType type) {
    switch (type) {
      case OperatorStateType.focused:
        return 'Focused';
      case OperatorStateType.learning:
        return 'Learning';
      case OperatorStateType.building:
        return 'Building';
      case OperatorStateType.recovery:
        return 'Recovery';
      case OperatorStateType.drifting:
        return 'Drifting';
      case OperatorStateType.avoiding:
        return 'Avoiding';
      case OperatorStateType.idle:
        return 'Idle';
      case OperatorStateType.sleeping:
        return 'Sleeping';
    }
  }
}
