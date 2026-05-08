import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/l10n/app_localizations.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/app_theme_colors.dart';
import '../features/auth/presentation/providers/auth_providers.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/home/presentation/screens/main_shell.dart';

class ExodusApp extends ConsumerWidget {
  const ExodusApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Lock to portrait, set status bar style once
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: AppThemeColors.surface,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));

    final authState = ref.watch(currentUserProvider);

    return MaterialApp(
      title: 'Exodus',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: authState.when(
        data: (user) =>
            user != null ? const MainShell() : const LoginScreen(),
        loading: () => const Scaffold(
          backgroundColor: AppThemeColors.background,
          body: Center(
            child: CircularProgressIndicator(
              color: AppThemeColors.primary,
              strokeWidth: 2.5,
            ),
          ),
        ),
        error: (_, __) => const LoginScreen(),
      ),
    );
  }
}
