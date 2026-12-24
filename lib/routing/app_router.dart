import 'package:domain/domain.dart';
import 'package:go_router/go_router.dart';

import '../ui/calendar/calendar_screen.dart';
import '../ui/detail/detail_screen.dart';
import '../ui/detail/save_activity_screen.dart';
import '../ui/home/home_screen.dart';
import '../ui/recording/recording_screen.dart';
import '../ui/settings/settings_screen.dart';
import '../ui/shell/app_shell.dart';
import '../ui/splits/splits_screen.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/history',
                builder: (context, state) => const CalendarScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/record',
        builder: (context, state) {
          final raw = state.uri.queryParameters['type'];
          final type = switch (raw) {
            'WALK' => ActivityType.walk,
            'RUN' => ActivityType.run,
            _ => null,
          };
          return RecordingScreen(startType: type);
        },
      ),
      GoRoute(
        path: '/activity/:id/save',
        builder: (context, state) {
          return SaveActivityScreen(activityId: state.pathParameters['id']!);
        },
      ),
      GoRoute(
        path: '/activity/:id',
        builder: (context, state) {
          return DetailScreen(activityId: state.pathParameters['id']!);
        },
        routes: [
          GoRoute(
            path: 'splits',
            builder: (context, state) {
              return SplitsScreen(activityId: state.pathParameters['id']!);
            },
          ),
        ],
      ),
    ],
  );
}
