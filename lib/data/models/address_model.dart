import '../../domain/entities/address.dart';
import 'country_model.dart';
import 'state_model.dart';
import 'county_model.dart';

class AddressModel extends Address {
  const AddressModel({
    required super.id,
    required super.country,
    required super.state,
    required super.county,
    required super.streetAddress,
    required super.postalCode,
    super.isDefault = false,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'] ?? '',
      country: CountryModel.fromJson(json['country'] ?? {}),
      state: StateModel.fromJson(json['state'] ?? {}),
      county: CountyModel.fromJson(json['county'] ?? {}),
      streetAddress: json['streetAddress'] ?? '',
      postalCode: json['postalCode'] ?? '',
      isDefault: json['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'country': CountryModel.fromEntity(country).toJson(),
      'state': StateModel.fromEntity(state).toJson(),
      'county': CountyModel.fromEntity(county).toJson(),
      'streetAddress': streetAddress,
      'postalCode': postalCode,
      'isDefault': isDefault,
    };
  }

  factory AddressModel.fromEntity(Address address) {
    return AddressModel(
      id: address.id,
      country: address.country,
      state: address.state,
      county: address.county,
      streetAddress: address.streetAddress,
      postalCode: address.postalCode,
      isDefault: address.isDefault,
    );
  }
}
