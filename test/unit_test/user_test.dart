import 'package:flutter_test/flutter_test.dart';
import 'package:user_app/domain/entities/user.dart';
import 'package:user_app/domain/entities/address.dart';
import 'package:user_app/domain/entities/country.dart';
import 'package:user_app/domain/entities/state.dart';
import 'package:user_app/domain/entities/county.dart';

void main() {
  group('User Entity Tests', () {
    late User user;
    late Address address;
    late Country country;
    late State state;
    late County county;

    setUp(() {
      country = const Country(code: 'US', name: 'United States');
      state = const State(code: 'CA', name: 'California', countryCode: 'US');
      county = const County(
        code: 'LA',
        name: 'Los Angeles',
        stateCode: 'CA',
        countryCode: 'US',
      );
      address = Address(
        id: '1',
        country: country,
        state: state,
        county: county,
        streetAddress: '123 Main St',
        postalCode: '90210',
        isDefault: true,
      );
      user = User(
        id: '1',
        firstName: 'John',
        lastName: 'Doe',
        dateOfBirth: DateTime(1990, 1, 1),
        addresses: [address],
      );
    });

    test('should create a user with correct properties', () {
      expect(user.id, '1');
      expect(user.firstName, 'John');
      expect(user.lastName, 'Doe');
      expect(user.dateOfBirth, DateTime(1990, 1, 1));
      expect(user.addresses.length, 1);
      expect(user.addresses.first, address);
    });

    test('should support equality comparison', () {
      final user2 = User(
        id: '1',
        firstName: 'John',
        lastName: 'Doe',
        dateOfBirth: DateTime(1990, 1, 1),
        addresses: [address],
      );

      expect(user, equals(user2));
    });

    test('should support copyWith method', () {
      final updatedUser = user.copyWith(firstName: 'Jane', lastName: 'Smith');

      expect(updatedUser.firstName, 'Jane');
      expect(updatedUser.lastName, 'Smith');
      expect(updatedUser.id, user.id);
      expect(updatedUser.dateOfBirth, user.dateOfBirth);
    });

    test('should support multiple addresses', () {
      final address2 = Address(
        id: '2',
        country: country,
        state: state,
        county: county,
        streetAddress: '456 Oak Ave',
        postalCode: '90211',
        isDefault: false,
      );

      final userWithMultipleAddresses = user.copyWith(
        addresses: [address, address2],
      );

      expect(userWithMultipleAddresses.addresses.length, 2);
      expect(userWithMultipleAddresses.addresses.first.isDefault, true);
      expect(userWithMultipleAddresses.addresses.last.isDefault, false);
    });
  });

  group('Address Entity Tests', () {
    late Address address;
    late Country country;
    late State state;
    late County county;

    setUp(() {
      country = const Country(code: 'US', name: 'United States');
      state = const State(code: 'CA', name: 'California', countryCode: 'US');
      county = const County(
        code: 'LA',
        name: 'Los Angeles',
        stateCode: 'CA',
        countryCode: 'US',
      );
      address = Address(
        id: '1',
        country: country,
        state: state,
        county: county,
        streetAddress: '123 Main St',
        postalCode: '90210',
        isDefault: true,
      );
    });

    test('should create an address with correct properties', () {
      expect(address.id, '1');
      expect(address.country, country);
      expect(address.state, state);
      expect(address.county, county);
      expect(address.streetAddress, '123 Main St');
      expect(address.postalCode, '90210');
      expect(address.isDefault, true);
    });

    test('should support equality comparison', () {
      final address2 = Address(
        id: '1',
        country: country,
        state: state,
        county: county,
        streetAddress: '123 Main St',
        postalCode: '90210',
        isDefault: true,
      );

      expect(address, equals(address2));
    });

    test('should support copyWith method', () {
      final updatedAddress = address.copyWith(
        streetAddress: '456 Oak Ave',
        postalCode: '90211',
        isDefault: false,
      );

      expect(updatedAddress.streetAddress, '456 Oak Ave');
      expect(updatedAddress.postalCode, '90211');
      expect(updatedAddress.isDefault, false);
      expect(updatedAddress.id, address.id);
      expect(updatedAddress.country, address.country);
    });
  });

  group('Location Entity Tests', () {
    test('Country should support equality comparison', () {
      const country1 = Country(code: 'US', name: 'United States');
      const country2 = Country(code: 'US', name: 'United States');
      const country3 = Country(code: 'CA', name: 'Canada');

      expect(country1, equals(country2));
      expect(country1, isNot(equals(country3)));
    });

    test('State should support equality comparison', () {
      const state1 = State(code: 'CA', name: 'California', countryCode: 'US');
      const state2 = State(code: 'CA', name: 'California', countryCode: 'US');
      const state3 = State(code: 'NY', name: 'New York', countryCode: 'US');

      expect(state1, equals(state2));
      expect(state1, isNot(equals(state3)));
    });

    test('County should support equality comparison', () {
      const county1 = County(
        code: 'LA',
        name: 'Los Angeles',
        stateCode: 'CA',
        countryCode: 'US',
      );
      const county2 = County(
        code: 'LA',
        name: 'Los Angeles',
        stateCode: 'CA',
        countryCode: 'US',
      );
      const county3 = County(
        code: 'SF',
        name: 'San Francisco',
        stateCode: 'CA',
        countryCode: 'US',
      );

      expect(county1, equals(county2));
      expect(county1, isNot(equals(county3)));
    });
  });
}
