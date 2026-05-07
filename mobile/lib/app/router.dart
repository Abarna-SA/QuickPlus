import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/providers/auth_provider.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/register_screen.dart';

import '../features/auth/presentation/screens/forgot_password_screen.dart';
import '../features/scanner/presentation/screens/scanner_screen.dart';
import '../features/scanner/presentation/screens/scan_result_screen.dart';
import '../features/scanner/presentation/screens/scan_history_screen.dart';
import '../features/community/presentation/screens/community_screen.dart';
import '../features/settings/presentation/screens/settings_screen.dart';
import '../features/settings/presentation/screens/about_screen.dart';
import '../features/settings/presentation/screens/policy_screen.dart';
import '../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../core/widgets/shell_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/scanner',
    redirect: (context, state) {
      final isLoggedIn = authState.isAuthenticated;
      final isLoggingIn = state.uri.path == '/login' ||
          state.uri.path == '/register' ||
          state.uri.path == '/forgot-password' ||
          state.uri.path == '/onboarding';

      // Still loading — don't redirect
      if (authState.status == AuthStatus.initial) return null;

      // Not logged in + trying to access protected route → login
      if (!isLoggedIn && !isLoggingIn) return '/login';

      // Logged in + trying to access auth routes → scanner
      if (isLoggedIn && isLoggingIn) return '/scanner';

      return null;
    },
    routes: [
      // ── Onboarding ──
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // ── Auth ──
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),

      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // ── Main App (with bottom navigation) ──
      ShellRoute(
        builder: (context, state, child) => ShellScreen(child: child),
        routes: [
          GoRoute(
            path: '/scanner',
            builder: (context, state) => const ScannerScreen(),
          ),
          GoRoute(
            path: '/history',
            builder: (context, state) => const ScanHistoryScreen(),
          ),
          GoRoute(
            path: '/community',
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;
              return CommunityScreen(initialData: extra);
            },
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),

      // ── Scan Result (overlay/detail) ──
      GoRoute(
        path: '/scan/:id',
        builder: (context, state) => ScanResultScreen(
          scanId: state.pathParameters['id']!,
        ),
      ),

      // ── Settings Sub-routes ──
      GoRoute(
        path: '/about',
        builder: (context, state) => const AboutScreen(),
      ),
      GoRoute(
        path: '/policy',
        builder: (context, state) => PolicyScreen(
          type: state.uri.queryParameters['type'] ?? 'privacy',
        ),
      ),
    ],
  );
});
