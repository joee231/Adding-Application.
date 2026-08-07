import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'logging_interceptor.dart';
import 'error_interceptor.dart';
import 'api_interceptor.dart';

import 'api_endpoints.dart';

@lazySingleton
class ApiClient {
  late final Dio dio;

  ApiClient(
    LoggingInterceptor loggingInterceptor,
    ErrorInterceptor errorInterceptor,
    ApiInterceptor apiInterceptor,
  ) {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        contentType: 'application/json',
      ),
    );

    dio.interceptors.addAll([
      apiInterceptor,
      loggingInterceptor,
      errorInterceptor,
    ]);
  }

  // Helper methods for common requests
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    return await dio.get(path, queryParameters: queryParameters);
  }

  Future<Response> post(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    return await dio.post(path, data: data, queryParameters: queryParameters);
  }

  Future<Response> put(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    return await dio.put(path, data: data, queryParameters: queryParameters);
  }

  Future<Response> delete(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    return await dio.delete(path, data: data, queryParameters: queryParameters);
  }
}
