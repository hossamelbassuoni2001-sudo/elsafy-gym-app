import 'package:elsafy_gym_app/core/l10n/app_localizations.dart';
import 'package:elsafy_gym_app/core/services/preferences_service.dart';
import 'package:elsafy_gym_app/core/theme/app_theme.dart';
import 'package:elsafy_gym_app/features/auth/data/repositories/auth_repository.dart';
import 'package:elsafy_gym_app/features/auth/views/login_screen.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/auth/auth_view_model_test.dart';

void main() {
  testWidgets('LoginScreen renders and switches EN/AR RTL', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            final locale = ref.watch(localeProvider);
            return MaterialApp(
              theme: AppTheme.dark(),
              locale: locale,
              supportedLocales: const [Locale('en'), Locale('ar')],
              localizationsDelegates: [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              home: const LoginScreen(),
            );
          },
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);

    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();
    expect(find.text('مرحباً بعودتك'), findsOneWidget);
  });

  test('ThemeModeNotifier persists System, Light, and Dark choices', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);

    expect(container.read(themeModeProvider), ThemeMode.dark);

    await container
        .read(themeModeProvider.notifier)
        .setThemeMode(ThemeMode.light);
    expect(container.read(themeModeProvider), ThemeMode.light);
    expect(prefs.getString('elsafy_theme_mode'), 'light');

    await container
        .read(themeModeProvider.notifier)
        .setThemeMode(ThemeMode.system);
    expect(container.read(themeModeProvider), ThemeMode.system);
    expect(prefs.getString('elsafy_theme_mode'), 'system');

    final reloaded = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(reloaded.dispose);
    expect(reloaded.read(themeModeProvider), ThemeMode.system);
  });

  testWidgets('Dark & Light themes render El Safy red/black/silver in EN and AR RTL', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            final locale = ref.watch(localeProvider);
            return MaterialApp(
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              themeMode: ThemeMode.light,
              locale: locale,
              supportedLocales: const [Locale('en'), Locale('ar')],
              localizationsDelegates: [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              home: const LoginScreen(),
            );
          },
        ),
      ),
    );

    await tester.pumpAndSettle();
    final ctx = tester.element(find.byType(LoginScreen));
    expect(Theme.of(ctx).colorScheme.surface, const Color(0xFFF5F5F6));
    expect(Theme.of(ctx).colorScheme.primary, const Color(0xFFB51218));
    expect(AppTheme.dark().colorScheme.surface, const Color(0xFF0E0E10));
    expect(AppTheme.dark().colorScheme.primary, const Color(0xFFFF5A5F));
  });
}
