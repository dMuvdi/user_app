import '../../domain/entities/user.dart';
import 'address_model.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.dateOfBirth,
    super.addresses = const [],
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      dateOfBirth: DateTime.parse(
        json['dateOfBirth'] ?? DateTime.now().toIso8601String(),
      ),
      addresses:
          (json['addresses'] as List<dynamic>?)
              ?.map((addressJson) => AddressModel.fromJson(addressJson))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'addresses':
          addresses
              .map((address) => AddressModel.fromEntity(address).toJson())
              .toList(),
    };
  }

  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      firstName: user.firstName,
      lastName: user.lastName,
      dateOfBirth: user.dateOfBirth,
      addresses: user.addresses,
    );
  }
}
