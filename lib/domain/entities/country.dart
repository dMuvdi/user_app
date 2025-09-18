import 'package:equatable/equatable.dart';

class Country extends Equatable {
  const Country({required this.code, required this.name, this.flag});

  final String code;
  final String name;
  final String? flag;

  Country copyWith({String? code, String? name, String? flag}) {
    return Country(
      code: code ?? this.code,
      name: name ?? this.name,
      flag: flag ?? this.flag,
    );
  }

  @override
  List<Object?> get props => [code, name, flag];
}
