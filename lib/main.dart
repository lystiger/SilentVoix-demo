import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/app_theme.dart';
import 'presentation/screens/device_screen.dart';
import 'presentation/screens/emergency_screen.dart';
import 'presentation/screens/history_screen.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/screens/live_translation_screen.dart';
import 'presentation/screens/onboarding_screen.dart';
import 'presentation/screens/splash_screen.dart';
import 'widgets/app_shell.dart';

void main() {
  runApp(const SilentVoixApp());
}

class SilentVoixApp extends StatelessWidget {
  const SilentVoixApp({super.key});

  static final GoRouter _router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingScreen()),
      ShellRoute(
        builder: (context, state, child) =>
            AppShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(path: '/', builder: (_, _) => const HomeScreen()),
          GoRoute(
            path: '/translate',
            builder: (_, _) => const LiveTranslationScreen(),
          ),
          GoRoute(
            path: '/emergency',
            builder: (_, _) => const EmergencyScreen(),
          ),
          GoRoute(path: '/history', builder: (_, _) => const HistoryScreen()),
          GoRoute(path: '/device', builder: (_, _) => const DeviceScreen()),
        ],
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SilentVoix',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: _router,
    );
  }
}
