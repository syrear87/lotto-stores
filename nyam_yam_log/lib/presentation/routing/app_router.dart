import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../pages/onboarding_page.dart';
import '../pages/home_page.dart';
import '../pages/add_edit_meal_page.dart';
import '../pages/history_page.dart';
import '../pages/settings_page.dart';
import '../../application/notifiers/notifiers.dart';

/// 앱 라우터
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/onboarding',
    routes: [
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/add-meal',
        name: 'add-meal',
        builder: (context, state) {
          final mealId = state.uri.queryParameters['mealId'];
          return AddEditMealPage(mealId: mealId);
        },
      ),
      GoRoute(
        path: '/history',
        name: 'history',
        builder: (context, state) => const HistoryPage(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsPage(),
      ),
    ],
    redirect: (context, state) {
      // 프로필이 없으면 온보딩으로 리다이렉트
      final profileAsync = ref.read(profileProvider);
      final isOnboarding = state.uri.path == '/onboarding';

      if (profileAsync.hasValue &&
          profileAsync.value == null &&
          !isOnboarding) {
        return '/onboarding';
      }

      if (profileAsync.hasValue && profileAsync.value != null && isOnboarding) {
        return '/home';
      }

      return null;
    },
  );
});
