import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/splash/ui/splash_screen.dart';
import '../features/auth/ui/onboarding_screen.dart';
import '../features/auth/ui/login_screen.dart';
import '../features/role/ui/role_select_screen.dart';
import '../features/home/ui/home_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, __) => const SplashScreen()),
      GoRoute(path: '/onboarding', builder: (_, __) => const OnboardingScreen()),
      GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/role', builder: (_, __) => const RoleSelectScreen()),
      GoRoute(path: '/app', builder: (_, __) => const HomeShell()),
    ],
  );
});
