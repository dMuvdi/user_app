import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../data/datasources/location_remote_data_source.dart';
import '../../data/datasources/user_local_data_source.dart';
import '../../data/repositories/location_repository_impl.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repositories/location_repository.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/usecases/get_countries.dart';
import '../../domain/usecases/get_states.dart';
import '../../domain/usecases/get_counties.dart';
import '../../domain/usecases/save_user.dart';
import '../../domain/usecases/get_user.dart';
import '../../core/network/network_info.dart';
import '../../core/network/dio_api_service.dart';
import '../../core/constants/api_constants.dart';

final sl = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  // External dependencies
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio();
    // Don't set baseUrl since we're using full URLs for different APIs
    dio.options.connectTimeout = Duration(
      milliseconds: ApiConstants.connectTimeout,
    );
    dio.options.receiveTimeout = Duration(
      milliseconds: ApiConstants.receiveTimeout,
    );
    return dio;
  });

  // Initialize and register DioApiService
  sl.registerLazySingleton<DioApiService>(() {
    final apiService = DioApiService();
    apiService.initialize();
    return apiService;
  });

  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

  // Data sources
  sl.registerLazySingleton<LocationRemoteDataSource>(
    () => LocationRemoteDataSourceImpl(sl<DioApiService>()),
  );

  sl.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<LocationRepository>(
    () => LocationRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );

  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(localDataSource: sl(), networkInfo: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetCountries(sl()));
  sl.registerLazySingleton(() => GetStates(sl()));
  sl.registerLazySingleton(() => GetCounties(sl()));
  sl.registerLazySingleton(() => SaveUser(sl()));
  sl.registerLazySingleton(() => GetUser(sl()));
}
