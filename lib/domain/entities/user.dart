import 'package:equatable/equatable.dart';
import 'address.dart';

class User extends Equatable {
  const User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    this.addresses = const [],
  });

  final String id;
  final String firstName;
  final String lastName;
  final DateTime dateOfBirth;
  final List<Address> addresses;

  User copyWith({
    String? id,
    String? firstName,
    String? lastName,
    DateTime? dateOfBirth,
    List<Address>? addresses,
  }) {
    return User(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      addresses: addresses ?? this.addresses,
    );
  }

  @override
  List<Object?> get props => [id, firstName, lastName, dateOfBirth, addresses];
}
