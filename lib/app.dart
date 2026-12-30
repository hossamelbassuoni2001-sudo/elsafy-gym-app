import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/l10n/app_localizations.dart';
import 'core/router/app_router.dart';
import 'core/services/preferences_service.dart';
import 'core/services/screen_protection_service.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/screen_protection_overlay.dart';

/// Root widget for El-Safy (الصافى).
class ElSafyApp extends ConsumerStatefulWidget {
  const ElSafyApp({super.key});

  @override
  ConsumerState<ElSafyApp> createState() => _ElSafyAppState();
}

class _ElSafyAppState extends ConsumerState<ElSafyApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future.microtask(
      () => ref.read(screenProtectionServiceProvider).initialize(),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final isInactive =
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused;
    ref
        .read(screenProtectionServiceProvider)
        .handleAppLifecycleState(isInactive);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (ctx) => AppLocalizations.of(ctx).appTitle,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
      builder: (context, child) =>
          ScreenProtectionOverlay(child: child ?? const SizedBox.shrink()),
    );
  }
}
