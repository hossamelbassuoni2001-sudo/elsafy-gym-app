import 'package:elsafy_gym_app/core/router/app_router.dart';
import 'package:elsafy_gym_app/core/router/route_names.dart';
import 'package:elsafy_gym_app/features/auth/data/models/app_user.dart';
import 'package:elsafy_gym_app/features/auth/data/models/user_role.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const admin = AppUser(
    uid: 'a1',
    name: 'Admin',
    email: 'a@elsafy.app',
    role: UserRole.admin,
  );
  const trainer = AppUser(
    uid: 't1',
    name: 'Trainer',
    email: 't@elsafy.app',
    role: UserRole.trainer,
  );
  const inactiveTrainee = AppUser(
    uid: 'm1',
    name: 'Inactive',
    email: 'm@elsafy.app',
    role: UserRole.trainee,
    active: false,
  );

  test('redirects to splash while auth is loading', () {
    expect(
      resolveAuthRedirect(
        authState: const AsyncLoading(),
        location: RouteNames.login,
      ),
      RouteNames.splash,
    );
  });

  test('redirects unauthenticated or inactive user to login', () {
    expect(
      resolveAuthRedirect(
        authState: const AsyncData(null),
        location: RouteNames.adminDashboard,
      ),
      RouteNames.login,
    );
    expect(
      resolveAuthRedirect(
        authState: const AsyncData(inactiveTrainee),
        location: RouteNames.traineeHome,
      ),
      RouteNames.login,
    );
  });

  test('redirects signed-in user from login to their role home', () {
    expect(
      resolveAuthRedirect(
        authState: const AsyncData(admin),
        location: RouteNames.login,
      ),
      RouteNames.adminDashboard,
    );
    expect(
      resolveAuthRedirect(
        authState: const AsyncData(trainer),
        location: RouteNames.splash,
      ),
      RouteNames.trainerCheckIn,
    );
  });

  test('blocks cross-role access and allows settings', () {
    expect(
      resolveAuthRedirect(
        authState: const AsyncData(trainer),
        location: RouteNames.adminDashboard,
      ),
      RouteNames.trainerCheckIn,
    );
    expect(
      resolveAuthRedirect(
        authState: const AsyncData(trainer),
        location: RouteNames.settings,
      ),
      isNull,
    );
  });
}
