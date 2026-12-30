import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/data/models/app_user.dart';
import '../../features/auth/data/models/user_role.dart';
import '../../features/auth/views/login_screen.dart';
import '../../features/auth/views/profile_settings_screen.dart';
import '../../features/auth/views/role_home_placeholder_screen.dart';
import '../../features/auth/views/splash_screen.dart';
import '../../features/auth/views/managers/auth_view_model.dart';
import 'route_names.dart';

/// Pure helper for role-based route resolution and guard checks (unit-testable).
String? resolveAuthRedirect({
  required AsyncValue<AppUser?> authState,
  required String location,
}) {
  if (authState.isLoading) {
    return location == RouteNames.splash ? null : RouteNames.splash;
  }

  final user = authState.valueOrNull;
  if (user == null || !user.active) {
    return location == RouteNames.login ? null : RouteNames.login;
  }

  final defaultHome = homeRouteForRole(user.role);

  if (location == RouteNames.splash || location == RouteNames.login) {
    return defaultHome;
  }

  if (location == RouteNames.settings) {
    return null;
  }

  if (location.startsWith('/admin') && user.role != UserRole.admin) {
    return defaultHome;
  }
  if (location.startsWith('/trainer') && user.role != UserRole.trainer) {
    return defaultHome;
  }
  if (location.startsWith('/trainee') && user.role != UserRole.trainee) {
    return defaultHome;
  }

  return null;
}

String homeRouteForRole(UserRole role) {
  return switch (role) {
    UserRole.admin => RouteNames.adminDashboard,
    UserRole.trainer => RouteNames.trainerHome,
    UserRole.trainee => RouteNames.traineeHome,
  };
}

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: RouteNames.splash,
    redirect: (BuildContext context, GoRouterState state) {
      return resolveAuthRedirect(
        authState: authState,
        location: state.matchedLocation,
      );
    },
    routes: [
      GoRoute(
        path: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteNames.settings,
        builder: (context, state) => const ProfileSettingsScreen(),
      ),
      GoRoute(
        path: RouteNames.adminDashboard,
        builder: (context, state) =>
            const RoleHomePlaceholderScreen(role: UserRole.admin),
      ),
      GoRoute(
        path: RouteNames.trainerHome,
        builder: (context, state) =>
            const RoleHomePlaceholderScreen(role: UserRole.trainer),
      ),
      GoRoute(
        path: RouteNames.traineeHome,
        builder: (context, state) =>
            const RoleHomePlaceholderScreen(role: UserRole.trainee),
      ),
    ],
  );
});
