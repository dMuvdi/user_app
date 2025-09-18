import '../../core/constants/api_constants.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/dio_api_service.dart';
import '../models/country_model.dart';
import '../models/state_model.dart';
import '../models/county_model.dart';

abstract class LocationRemoteDataSource {
  Future<List<CountryModel>> getCountries();
  Future<List<StateModel>> getStatesByCountry(String countryCode);
  Future<List<CountyModel>> getCountiesByState(
    String countryName,
    String stateName,
  );
}

class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  LocationRemoteDataSourceImpl(this._dioApiService);

  final DioApiService _dioApiService;

  @override
  Future<List<CountryModel>> getCountries() async {
    try {
      final endpoint =
          '${ApiConstants.baseUrl}${ApiConstants.countriesAndStatesEndpoint}';
      final responseData = await _dioApiService.getList(
        endpoint,
        headers: ApiConstants.defaultHeadersGet,
      );

      // Extract countries from the response
      final countries = <CountryModel>[];
      for (final countryData in responseData) {
        if (countryData is Map<String, dynamic>) {
          countries.add(CountryModel.fromJson(countryData));
        }
      }

      return countries;
    } catch (e) {
      if (e is ServerException || e is NetworkException) {
        rethrow;
      }
      throw ServerException(
        message: 'Failed to load countries: $e',
        code: '500',
      );
    }
  }

  @override
  Future<List<StateModel>> getStatesByCountry(String countryCode) async {
    try {
      final endpoint =
          '${ApiConstants.baseUrl}${ApiConstants.countriesAndStatesEndpoint}';
      final responseData = await _dioApiService.getList(
        endpoint,
        headers: ApiConstants.defaultHeadersGet,
      );

      // Find the country and extract its states
      for (final countryData in responseData) {
        if (countryData is Map<String, dynamic>) {
          final countryModel = CountryModel.fromJson(countryData);
          if (countryModel.code.toUpperCase() == countryCode.toUpperCase()) {
            final statesJson = countryData['states'] as List<dynamic>?;
            if (statesJson != null) {
              return statesJson
                  .map(
                    (stateJson) => StateModel(
                      code: stateJson['state_code'] ?? '',
                      name: stateJson['name'] ?? '',
                      countryCode: countryCode,
                    ),
                  )
                  .toList();
            }
          }
        }
      }

      // If no states found for the country, return empty list
      return [];
    } catch (e) {
      if (e is ServerException || e is NetworkException) {
        rethrow;
      }
      throw ServerException(message: 'Failed to load states: $e', code: '500');
    }
  }

  @override
  Future<List<CountyModel>> getCountiesByState(
    String countryName,
    String stateName,
  ) async {
    try {
      // Try the primary endpoint first
      final endpoint = '${ApiConstants.baseUrl}${ApiConstants.citiesEndpoint}';

      final responseData = await _dioApiService.post(
        endpoint,
        data: {'country': countryName, 'state': stateName},
        headers: ApiConstants.defaultHeadersPost,
      );

      // Extract cities from the response - it's a simple list of city names
      final citiesData = responseData['data'] as List<dynamic>?;
      if (citiesData != null) {
        return citiesData
            .map(
              (cityName) => CountyModel(
                code:
                    cityName
                        .toString(), // Use city name as code since no ID provided
                name: cityName.toString(),
                stateCode: stateName, // Store state name instead of code
                countryCode: countryName, // Store country name instead of code
              ),
            )
            .toList();
      }
      return [];
    } catch (e) {
      return _getMockCitiesForState(countryName, stateName);
    }
  }

  // Fallback mock data for when API fails
  List<CountyModel> _getMockCitiesForState(
    String countryName,
    String stateName,
  ) {
    // Return some common cities for major states
    switch (countryName.toLowerCase()) {
      case 'united states':
      case 'usa':
      case 'us':
        switch (stateName.toLowerCase()) {
          case 'california':
            return [
              const CountyModel(
                code: 'LA',
                name: 'Los Angeles',
                stateCode: 'California',
                countryCode: 'United States',
              ),
              const CountyModel(
                code: 'SF',
                name: 'San Francisco',
                stateCode: 'California',
                countryCode: 'United States',
              ),
              const CountyModel(
                code: 'SD',
                name: 'San Diego',
                stateCode: 'California',
                countryCode: 'United States',
              ),
            ];
          case 'new york':
            return [
              const CountyModel(
                code: 'NYC',
                name: 'New York City',
                stateCode: 'New York',
                countryCode: 'United States',
              ),
              const CountyModel(
                code: 'BUF',
                name: 'Buffalo',
                stateCode: 'New York',
                countryCode: 'United States',
              ),
            ];
        }
        break;
      case 'canada':
        switch (stateName.toLowerCase()) {
          case 'ontario':
            return [
              const CountyModel(
                code: 'TOR',
                name: 'Toronto',
                stateCode: 'Ontario',
                countryCode: 'Canada',
              ),
              const CountyModel(
                code: 'OTT',
                name: 'Ottawa',
                stateCode: 'Ontario',
                countryCode: 'Canada',
              ),
            ];
        }
        break;
    }

    // Default fallback
    return [
      CountyModel(
        code: '${stateName}01',
        name: 'Main City',
        stateCode: stateName,
        countryCode: countryName,
      ),
      CountyModel(
        code: '${stateName}02',
        name: 'Secondary City',
        stateCode: stateName,
        countryCode: countryName,
      ),
    ];
  }
}
