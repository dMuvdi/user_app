import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart';
import '../../domain/entities/country.dart';
import '../../domain/entities/state.dart';
import '../../domain/entities/county.dart';
import '../../domain/repositories/location_repository.dart';
import '../datasources/location_remote_data_source.dart';

class LocationRepositoryImpl implements LocationRepository {
  LocationRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  final LocationRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  @override
  Future<List<Country>> getCountries() async {
    if (await networkInfo.isConnected) {
      try {
        final countryModels = await remoteDataSource.getCountries();
        return countryModels;
      } on ServerException catch (e) {
        throw ServerFailure(message: e.message, code: e.code);
      } on NetworkException catch (e) {
        throw NetworkFailure(message: e.message, code: e.code);
      }
    } else {
      throw const NetworkFailure(message: 'No internet connection');
    }
  }

  @override
  Future<List<State>> getStatesByCountry(String countryCode) async {
    if (await networkInfo.isConnected) {
      try {
        final stateModels = await remoteDataSource.getStatesByCountry(
          countryCode,
        );
        return stateModels;
      } on ServerException catch (e) {
        throw ServerFailure(message: e.message, code: e.code);
      } on NetworkException catch (e) {
        throw NetworkFailure(message: e.message, code: e.code);
      }
    } else {
      throw const NetworkFailure(message: 'No internet connection');
    }
  }

  @override
  Future<List<County>> getCountiesByState(
    String countryName,
    String stateName,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final countyModels = await remoteDataSource.getCountiesByState(
          countryName,
          stateName,
        );
        return countyModels;
      } on ServerException catch (e) {
        throw ServerFailure(message: e.message, code: e.code);
      } on NetworkException catch (e) {
        throw NetworkFailure(message: e.message, code: e.code);
      }
    } else {
      throw const NetworkFailure(message: 'No internet connection');
    }
  }
}
