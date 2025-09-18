import '../../domain/entities/county.dart';

class CountyModel extends County {
  const CountyModel({
    required super.code,
    required super.name,
    required super.stateCode,
    required super.countryCode,
  });

  factory CountyModel.fromJson(Map<String, dynamic> json) {
    return CountyModel(
      code: json['id']?.toString() ?? json['code'] ?? '',
      name: json['name'] ?? '',
      stateCode: json['state_code'] ?? json['stateCode'] ?? '',
      countryCode: json['country_code'] ?? json['countryCode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'stateCode': stateCode,
      'countryCode': countryCode,
    };
  }

  factory CountyModel.fromEntity(County county) {
    return CountyModel(
      code: county.code,
      name: county.name,
      stateCode: county.stateCode,
      countryCode: county.countryCode,
    );
  }
}
