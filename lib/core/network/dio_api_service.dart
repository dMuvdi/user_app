import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../errors/exceptions.dart';

class DioApiService {
  static final DioApiService _instance = DioApiService._internal();
  factory DioApiService() => _instance;
  DioApiService._internal();

  late final Dio _dio;

  void initialize() {
    _dio = GetIt.instance<Dio>();

    // Temporarily disable LogInterceptor to test if it's causing query params issue
    // _dio.interceptors.add(
    //   LogInterceptor(
    //     requestBody: true,
    //     responseBody: true,
    //     requestHeader: true,
    //     responseHeader: true,
    //     error: true,
    //   ),
    // );

    _dio.options.followRedirects = false;
    _dio.options.validateStatus = (status) => status != null && status < 500;
  }

  /// Centralized GET request method
  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
        options: Options(
          headers: headers,
          receiveTimeout: timeout,
          sendTimeout: timeout,
        ),
      );

      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw ServerException(
          message: 'HTTP ${response.statusCode}: ${response.statusMessage}',
          code: response.statusCode.toString(),
        );
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw ServerException(message: 'Unexpected error: $e', code: '500');
    }
  }

  /// Centralized GET request method for list responses
  Future<List<dynamic>> getList(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
        options: Options(
          headers: headers,
          receiveTimeout: timeout,
          sendTimeout: timeout,
        ),
      );

      if (response.statusCode == 200) {
        if (response.data is List) {
          return response.data;
        } else if (response.data is Map<String, dynamic>) {
          final data = response.data as Map<String, dynamic>;
          if (data.containsKey('data') && data['data'] is List) {
            return data['data'] as List<dynamic>;
          }
        }
        throw ServerException(
          message:
              'Invalid response format: expected List or Map with data field',
          code: '422',
        );
      } else {
        throw ServerException(
          message: 'HTTP ${response.statusCode}: ${response.statusMessage}',
          code: response.statusCode.toString(),
        );
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw ServerException(message: 'Unexpected error: $e', code: '500');
    }
  }

  /// Centralized POST request method
  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? data,
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    try {

      final response = await _dio.post(
        endpoint,
        data: data,
        options: Options(
          headers: headers,
          receiveTimeout: timeout,
          sendTimeout: timeout,
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 301) {
        return response.data;
      } else {
        throw ServerException(
          message:
              'HTTP ${response.statusCode}: ${response.statusMessage}. Response: ${response.data}',
          code: response.statusCode.toString(),
        );
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw ServerException(message: 'Unexpected error: $e', code: '500');
    }
  }

  /// Handle Dio exceptions and convert to our custom exceptions
  Exception _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return NetworkException(message: 'Connection timeout');
      case DioExceptionType.connectionError:
        return NetworkException(message: 'No internet connection');
      case DioExceptionType.badResponse:
        return ServerException(
          message: e.response?.data?['message'] ?? e.message ?? 'Server error',
          code: e.response?.statusCode.toString() ?? '500',
        );
      case DioExceptionType.cancel:
        return ServerException(message: 'Request was cancelled', code: '408');
      default:
        return ServerException(
          message: e.message ?? 'Unknown network error',
          code: '500',
        );
    }
  }
}
