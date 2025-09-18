import '../entities/country.dart';
import '../entities/state.dart';
import '../entities/county.dart';

abstract class LocationRepository {
  Future<List<Country>> getCountries();
  Future<List<State>> getStatesByCountry(String countryCode);
  Future<List<County>> getCountiesByState(String countryName, String stateName);
}
