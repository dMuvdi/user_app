import '../entities/state.dart';
import '../repositories/location_repository.dart';

class GetStates {
  const GetStates(this._repository);

  final LocationRepository _repository;

  Future<List<State>> call(String countryCode) async {
    return await _repository.getStatesByCountry(countryCode);
  }
}
