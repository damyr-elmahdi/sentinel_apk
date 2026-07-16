import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/alerts/presentation/alert_detail_screen.dart';
import '../../features/alerts/presentation/alerts_list_screen.dart';
import '../../features/auth/presentation/auth_controller.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/zones/presentation/zone_detail_screen.dart';
import '../../features/zones/presentation/zones_list_screen.dart';
import 'app_shell.dart';

/// Notifies the router whenever auth state changes, so `redirect` re-runs
/// (e.g. after login or logout) without recreating the `GoRouter` itself.
class _AuthRefreshNotifier extends ChangeNotifier {
  _AuthRefreshNotifier(Ref ref) {
    ref.listen(authControllerProvider, (previous, next) => notifyListeners());
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _AuthRefreshNotifier(ref);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refresh,
    redirect: (context, state) {
      final authState = ref.read(authControllerProvider);
      final splashing = state.matchedLocation == '/splash';
      final loggingIn = state.matchedLocation == '/login';

      if (authState.isLoading) return splashing ? null : '/splash';

      final loggedIn = authState.valueOrNull != null;
      if (!loggedIn) return loggingIn ? null : '/login';
      if (loggingIn || splashing) return '/dashboard';
      return null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: '/dashboard', builder: (context, state) => const DashboardScreen())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/zones',
                builder: (context, state) => const ZonesListScreen(),
                routes: [
                  GoRoute(
                    path: ':zoneId',
                    builder: (context, state) =>
                        ZoneDetailScreen(zoneId: state.pathParameters['zoneId']!),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/alerts',
                builder: (context, state) => const AlertsListScreen(),
                routes: [
                  GoRoute(
                    path: ':alertId',
                    builder: (context, state) =>
                        AlertDetailScreen(alertId: state.pathParameters['alertId']!),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen())],
          ),
        ],
      ),
    ],
  );
});
