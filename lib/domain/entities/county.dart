import 'package:equatable/equatable.dart';

class County extends Equatable {
  const County({
    required this.code,
    required this.name,
    required this.stateCode,
    required this.countryCode,
  });

  final String code;
  final String name;
  final String stateCode;
  final String countryCode;

  County copyWith({
    String? code,
    String? name,
    String? stateCode,
    String? countryCode,
  }) {
    return County(
      code: code ?? this.code,
      name: name ?? this.name,
      stateCode: stateCode ?? this.stateCode,
      countryCode: countryCode ?? this.countryCode,
    );
  }

  @override
  List<Object?> get props => [code, name, stateCode, countryCode];
}
