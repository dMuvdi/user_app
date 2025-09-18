import 'package:equatable/equatable.dart';

class State extends Equatable {
  const State({
    required this.code,
    required this.name,
    required this.countryCode,
  });

  final String code;
  final String name;
  final String countryCode;

  State copyWith({String? code, String? name, String? countryCode}) {
    return State(
      code: code ?? this.code,
      name: name ?? this.name,
      countryCode: countryCode ?? this.countryCode,
    );
  }

  @override
  List<Object?> get props => [code, name, countryCode];
}
