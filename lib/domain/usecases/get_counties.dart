import '../entities/county.dart';
import '../repositories/location_repository.dart';

class GetCounties {
  const GetCounties(this._repository);

  final LocationRepository _repository;

  Future<List<County>> call(String countryName, String stateName) async {
    return await _repository.getCountiesByState(countryName, stateName);
  }
}
