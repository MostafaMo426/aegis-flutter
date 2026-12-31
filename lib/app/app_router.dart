import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/court/presentation/screens/court_case_detail_screen.dart';
import '../features/court/presentation/screens/court_list_screen.dart';
import '../features/court/presentation/screens/court_new_case_screen.dart';
import '../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../features/focus/presentation/screens/focus_active_screen.dart';
import '../features/focus/presentation/screens/focus_setup_screen.dart';
import '../features/identity/presentation/screens/alter_ego_screen.dart';
import '../features/identity/presentation/screens/non_negotiables_screen.dart';
import '../features/mission/presentation/screens/mission_detail_screen.dart';
import '../features/mission/presentation/screens/mission_list_screen.dart';
import '../features/onboarding/presentation/providers/onboarding_completion_notifier.dart';
import '../features/onboarding/presentation/screens/onboarding_flow_screen.dart';
import '../features/settings/presentation/screens/settings_screen.dart';
import 'app_shell.dart';

/// Route tree scoped to this MVP slice's real destinations -- a genuine
/// subset of the full Navigation and Routing Specification's tree, not a
/// redesign of it. Every path here is a literal prefix of a path that
/// exists in the full spec (e.g. `/operator/court` remains the eventual
/// full path once the Operator hub itself is built; this slice mounts
/// Court directly under a flat root for now).
///
/// The onboarding guard (Navigation Spec §9) redirects any route to
/// `/onboarding` until AppSettingsStore.onboardingComplete is true. GoRouter
/// only re-runs `redirect` when notified via `refreshListenable`, which is
/// why OnboardingCompletionNotifier is a real ChangeNotifier rather than a
/// plain provider value.
final routerProvider = Provider<GoRouter>((ref) {
  final completionNotifier = ref.watch(onboardingCompletionNotifierProvider);

  return GoRouter(
    initialLocation: '/dashboard',
    refreshListenable: completionNotifier,
    redirect: (context, state) {
      final isOnboarding = state.matchedLocation == '/onboarding';
      if (!completionNotifier.isComplete && !isOnboarding) {
        return '/onboarding';
      }
      if (completionNotifier.isComplete && isOnboarding) {
        return '/dashboard';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingFlowScreen(),
      ),
      GoRoute(
        path: '/focus/active',
        builder: (context, state) => const FocusActiveScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/mission',
            builder: (context, state) => const MissionListScreen(),
            routes: [
              GoRoute(
                path: ':missionId',
                builder: (context, state) => MissionDetailScreen(
                  missionId: state.pathParameters['missionId']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/court',
            builder: (context, state) => const CourtListScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const CourtNewCaseScreen(),
              ),
              GoRoute(
                path: ':caseId',
                builder: (context, state) => CourtCaseDetailScreen(
                  caseId: state.pathParameters['caseId']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/identity/nonnegotiables',
            builder: (context, state) => const NonNegotiablesScreen(),
          ),
          GoRoute(
            path: '/identity/alterego',
            builder: (context, state) => const AlterEgoScreen(),
          ),
          GoRoute(
            path: '/focus',
            builder: (context, state) => const FocusSetupScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  );
});
