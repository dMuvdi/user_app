import '../../domain/entities/country.dart';

class CountryModel extends Country {
  const CountryModel({required super.code, required super.name, super.flag});

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      code: json['iso2'] ?? json['code'] ?? '',
      name: json['name'] ?? '',
      flag: json['flag'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'code': code, 'name': name, 'flag': flag};
  }

  factory CountryModel.fromEntity(Country country) {
    return CountryModel(
      code: country.code,
      name: country.name,
      flag: country.flag,
    );
  }
}
