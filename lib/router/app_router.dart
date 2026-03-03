import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/pokemon/presentation/screens/home/home_screen.dart';
import '../features/pokemon/presentation/screens/onboarding/onboarding_screen.dart';
import '../features/pokemon/presentation/screens/pokemon_detail/pokemon_detail_screen.dart';
import '../features/pokemon/presentation/screens/splash/splash_screen.dart';

/// Router de la aplicación impulsado por [GoRouter].
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, __) => const SplashScreen()),
    GoRoute(
      path: '/onboarding',
      pageBuilder: (_, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const OnboardingScreen(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    ),
    GoRoute(
      path: '/home',
      pageBuilder: (_, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const HomeScreen(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    ),
    GoRoute(
      path: '/pokemon/:name',
      pageBuilder: (_, state) {
        final name = state.pathParameters['name']!;
        return CustomTransitionPage(
          key: state.pageKey,
          child: PokemonDetailScreen(name: name),
          transitionsBuilder: (_, animation, __, child) => SlideTransition(
            position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                .animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeInOut),
                ),
            child: child,
          ),
        );
      },
    ),
  ],
);
