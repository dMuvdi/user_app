import '../../domain/entities/state.dart';

class StateModel extends State {
  const StateModel({
    required super.code,
    required super.name,
    required super.countryCode,
  });

  factory StateModel.fromJson(Map<String, dynamic> json) {
    return StateModel(
      code: json['state_code'] ?? json['code'] ?? '',
      name: json['name'] ?? '',
      countryCode: json['country_code'] ?? json['countryCode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'code': code, 'name': name, 'countryCode': countryCode};
  }

  factory StateModel.fromEntity(State state) {
    return StateModel(
      code: state.code,
      name: state.name,
      countryCode: state.countryCode,
    );
  }
}
