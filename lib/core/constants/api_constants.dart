class ApiConstants {
  // CountriesNow API - Free and comprehensive
  static const String baseUrl = 'https://countriesnow.space/api/v0.1';
  static const String countriesAndStatesEndpoint = '/countries/states';
  static const String citiesEndpoint = '/countries/state/cities';

  // Timeout settings
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;

  static const Map<String, String> defaultHeadersGet = {
    'Accept': 'application/json',
    'Content-Type': 'application/json; charset=UTF-8',
  };

  // Headers
  static const Map<String, String> defaultHeadersPost = {
    'Content-Type': 'application/json; charset=UTF-8',
    'Accept': 'application/json',
    'Content-Length': '100',
    'Connection': 'keep-alive',
    'Accept-Encoding': 'gzip, deflate, br',
    'Host': 'countriesnow.space',
  };
}
