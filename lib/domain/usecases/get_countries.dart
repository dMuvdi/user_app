import '../entities/country.dart';
import '../repositories/location_repository.dart';

class GetCountries {
  const GetCountries(this._repository);

  final LocationRepository _repository;

  Future<List<Country>> call() async {
    return await _repository.getCountries();
  }
}
