import 'package:equatable/equatable.dart';
import 'country.dart';
import 'state.dart';
import 'county.dart';

class Address extends Equatable {
  const Address({
    required this.id,
    required this.country,
    required this.state,
    required this.county,
    required this.streetAddress,
    required this.postalCode,
    this.isDefault = false,
  });

  final String id;
  final Country country;
  final State state;
  final County county;
  final String streetAddress;
  final String postalCode;
  final bool isDefault;

  Address copyWith({
    String? id,
    Country? country,
    State? state,
    County? county,
    String? streetAddress,
    String? postalCode,
    bool? isDefault,
  }) {
    return Address(
      id: id ?? this.id,
      country: country ?? this.country,
      state: state ?? this.state,
      county: county ?? this.county,
      streetAddress: streetAddress ?? this.streetAddress,
      postalCode: postalCode ?? this.postalCode,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  @override
  List<Object?> get props => [
    id,
    country,
    state,
    county,
    streetAddress,
    postalCode,
    isDefault,
  ];
}
