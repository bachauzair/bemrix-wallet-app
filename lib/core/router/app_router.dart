import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:fintech_wallet/features/shell/app_shell.dart';
import 'package:fintech_wallet/features/dashboard/screens/home_screen.dart';
import 'package:fintech_wallet/features/analytics/screens/analytics_screen.dart';
import 'package:fintech_wallet/features/transactions/screens/transactions_screen.dart';
import 'package:fintech_wallet/features/profile/screens/profile_screen.dart';
import 'package:fintech_wallet/features/transactions/screens/send_money_screen.dart';
import 'package:fintech_wallet/features/notifications/screens/notifications_screen.dart';
import 'package:fintech_wallet/features/auth/screens/lock_screen.dart';
import 'package:fintech_wallet/features/onboarding/screens/onboarding_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/lock',
  routes: [
    GoRoute(
      path: '/lock',
      builder: (context, state) => const LockScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => OnboardingScreen(
        onComplete: () => context.go('/home'),
      ),
    ),
    GoRoute(
      path: '/send',
      builder: (context, state) => const SendMoneyScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: '/home',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const HomeScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        ),
        GoRoute(
          path: '/analytics',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const AnalyticsScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        ),
        GoRoute(
          path: '/transactions',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const TransactionsScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        ),
        GoRoute(
          path: '/profile',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const ProfileScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        ),
      ],
    ),
  ],
);
