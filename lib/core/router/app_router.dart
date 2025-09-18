import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/onboarding/onboarding_screen.dart';
import '../../presentation/screens/form/personal_info_screen.dart';
import '../../presentation/screens/form/address_screen.dart';
import '../../presentation/screens/form/review_screen.dart';
import '../../presentation/screens/user_data/user_data_screen.dart';

class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String personalInfo = '/personal-info';
  static const String address = '/address';
  static const String review = '/review';
  static const String userData = '/user-data';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: personalInfo,
        name: 'personal-info',
        builder: (context, state) => const PersonalInfoScreen(),
      ),
      GoRoute(
        path: address,
        name: 'address',
        builder: (context, state) => const AddressScreen(),
      ),
      GoRoute(
        path: review,
        name: 'review',
        builder: (context, state) => const ReviewScreen(),
      ),
      GoRoute(
        path: userData,
        name: 'user-data',
        builder: (context, state) => const UserDataScreen(),
      ),
    ],
    errorBuilder:
        (context, state) => Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Page not found',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'The page you are looking for does not exist.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => context.go(splash),
                  child: const Text('Go Home'),
                ),
              ],
            ),
          ),
        ),
  );
}
