class AppConstants {
  // App Info
  static const String appName = 'User Form App';
  static const String appVersion = '1.0.0';

  // Form Validation
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
  static const int minAddressLength = 5;
  static const int maxAddressLength = 200;

  // Date formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String apiDateFormat = 'yyyy-MM-dd';

  // Storage keys
  static const String userDataKey = 'user_data';
  static const String onboardingCompletedKey = 'onboarding_completed';
  static const String countriesCacheKey = 'countries_cache';
  static const String statesCacheKey = 'states_cache';
  static const String countiesCacheKey = 'counties_cache';

  // Cache duration (in hours)
  static const int cacheDurationHours = 24;
}
