import 'package:flutter_test/flutter_test.dart';
import 'package:user_app/core/constants/app_constants.dart';

void main() {
  group('Form Validation Tests', () {
    group('Name Validation', () {
      test('should accept valid names', () {
        expect(_validateName('John'), isNull);
        expect(_validateName('Mary Jane'), isNull);
        expect(_validateName('O\'Connor'), isNull);
      });

      test('should reject empty names', () {
        expect(_validateName(''), equals('This field is required'));
        expect(_validateName(null), equals('This field is required'));
      });

      test('should reject names that are too short', () {
        expect(
          _validateName('A'),
          equals(
            'Name must be at least ${AppConstants.minNameLength} characters',
          ),
        );
      });

      test('should reject names that are too long', () {
        final longName = 'A' * (AppConstants.maxNameLength + 1);
        expect(
          _validateName(longName),
          equals(
            'Name must be less than ${AppConstants.maxNameLength} characters',
          ),
        );
      });

      test('should reject names with invalid characters', () {
        expect(
          _validateName('John123'),
          equals('Name can only contain letters, spaces, and apostrophes'),
        );
        expect(
          _validateName('John@Doe'),
          equals('Name can only contain letters, spaces, and apostrophes'),
        );
        expect(
          _validateName('John-Doe'),
          equals('Name can only contain letters, spaces, and apostrophes'),
        );
      });
    });

    group('Date of Birth Validation', () {
      test('should accept valid dates', () {
        final validDate = DateTime(1990, 1, 1);
        expect(_validateDateOfBirth(validDate), isNull);

        final recentDate = DateTime.now().subtract(
          const Duration(days: 365 * 25),
        );
        expect(_validateDateOfBirth(recentDate), isNull);
      });

      test('should reject null date', () {
        expect(
          _validateDateOfBirth(null),
          equals('Please select your date of birth'),
        );
      });

      test('should reject dates that are too recent (under 13)', () {
        final youngDate = DateTime.now().subtract(
          const Duration(days: 365 * 10),
        );
        expect(
          _validateDateOfBirth(youngDate),
          equals('You must be at least 13 years old'),
        );
      });

      test('should reject dates that are too old', () {
        final oldDate = DateTime.now().subtract(
          const Duration(days: 365 * 130),
        );
        expect(
          _validateDateOfBirth(oldDate),
          equals('Please enter a valid date of birth'),
        );
      });
    });

    group('Address Validation', () {
      test('should accept valid addresses', () {
        expect(_validateStreetAddress('123 Main Street'), isNull);
        expect(_validateStreetAddress('456 Oak Avenue, Apt 2B'), isNull);
      });

      test('should reject empty addresses', () {
        expect(
          _validateStreetAddress(''),
          equals('Street address is required'),
        );
        expect(
          _validateStreetAddress(null),
          equals('Street address is required'),
        );
      });

      test('should reject addresses that are too short', () {
        expect(
          _validateStreetAddress('123'),
          equals(
            'Address must be at least ${AppConstants.minAddressLength} characters',
          ),
        );
      });

      test('should reject addresses that are too long', () {
        final longAddress = 'A' * (AppConstants.maxAddressLength + 1);
        expect(
          _validateStreetAddress(longAddress),
          equals(
            'Address must be less than ${AppConstants.maxAddressLength} characters',
          ),
        );
      });
    });

    group('Postal Code Validation', () {
      test('should accept valid postal codes', () {
        expect(_validatePostalCode('12345'), isNull);
        expect(_validatePostalCode('K1A 0A6'), isNull);
        expect(_validatePostalCode('SW1A 1AA'), isNull);
      });

      test('should reject empty postal codes', () {
        expect(_validatePostalCode(''), equals('Postal code is required'));
        expect(_validatePostalCode(null), equals('Postal code is required'));
      });

      test('should reject postal codes with invalid characters', () {
        expect(
          _validatePostalCode('12345@'),
          equals('Please enter a valid postal code'),
        );
        expect(
          _validatePostalCode('12345!'),
          equals('Please enter a valid postal code'),
        );
      });
    });
  });
}

// Helper validation functions (simplified versions of the actual validation logic)
String? _validateName(String? value) {
  if (value == null || value.isEmpty) {
    return 'This field is required';
  }
  if (value.length < AppConstants.minNameLength) {
    return 'Name must be at least ${AppConstants.minNameLength} characters';
  }
  if (value.length > AppConstants.maxNameLength) {
    return 'Name must be less than ${AppConstants.maxNameLength} characters';
  }
  if (!RegExp(r"^[a-zA-Z\s']+$").hasMatch(value)) {
    return 'Name can only contain letters, spaces, and apostrophes';
  }
  return null;
}

String? _validateDateOfBirth(DateTime? date) {
  if (date == null) {
    return 'Please select your date of birth';
  }
  final age = DateTime.now().difference(date).inDays / 365.25;
  if (age < 13) {
    return 'You must be at least 13 years old';
  }
  if (age > 120) {
    return 'Please enter a valid date of birth';
  }
  return null;
}

String? _validateStreetAddress(String? value) {
  if (value == null || value.isEmpty) {
    return 'Street address is required';
  }
  if (value.length < AppConstants.minAddressLength) {
    return 'Address must be at least ${AppConstants.minAddressLength} characters';
  }
  if (value.length > AppConstants.maxAddressLength) {
    return 'Address must be less than ${AppConstants.maxAddressLength} characters';
  }
  return null;
}

String? _validatePostalCode(String? value) {
  if (value == null || value.isEmpty) {
    return 'Postal code is required';
  }
  if (!RegExp(r'^[0-9\w\s-]+$').hasMatch(value)) {
    return 'Please enter a valid postal code';
  }
  return null;
}
