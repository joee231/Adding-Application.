import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      print('--- API REQUEST ---');
      print('URL: ${options.uri}');
      print('METHOD: ${options.method}');
      print('HEADERS: ${options.headers}');
      print('BODY: ${options.data}');
      print('-------------------');
    }
    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      print('--- API RESPONSE ---');
      print('STATUS: ${response.statusCode}');
      print('DATA: ${response.data}');
      print('--------------------');
    }
    return super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      print('--- API ERROR ---');
      print('URL: ${err.requestOptions.uri}');
      print('STATUS: ${err.response?.statusCode}');
      print('MESSAGE: ${err.message}');
      print('DATA: ${err.response?.data}');
      print('TYPE: ${err.type}');
      print('-----------------');
    }
    return super.onError(err, handler);
  }
}
