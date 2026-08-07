import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../services/token_manager.dart';
import '../router/app_router.dart';
import 'api_endpoints.dart';

@lazySingleton
class ApiInterceptor extends Interceptor {
  final TokenManager _tokenManager;

  ApiInterceptor(this._tokenManager);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _tokenManager.getAccessToken();
    final userId = await _tokenManager.getUserId();
    
    if (token != null) {
      options.headers['Authorization'] = 'bearer $token';
    }

    if (userId != null) {
      options.headers['userId'] = userId;
    }
    
    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      // Don't refresh if it's already the refresh token call failing
      if (err.requestOptions.path == ApiEndpoints.refreshToken) {
        await _tokenManager.clearTokens();
        AppRouter.router.go('/login');
        return handler.next(err);
      }

      final refreshToken = await _tokenManager.getRefreshToken();
      if (refreshToken != null) {
        try {
          print('DEBUG: ApiInterceptor -> Attempting Token Refresh');
          
          // Use a separate Dio instance to avoid recursive loops with the same interceptor
          final refreshDio = Dio(BaseOptions(baseUrl: ApiEndpoints.baseUrl));
          final response = await refreshDio.post(
            ApiEndpoints.refreshToken,
            data: {'refresh_token': refreshToken},
          );

          if (response.statusCode == 200) {
            final data = response.data['data'];
            final newToken = data['access_token'];
            final newRefresh = data['refresh_token'];

            await _tokenManager.saveAccessToken(newToken);
            await _tokenManager.saveRefreshToken(newRefresh);

            print('DEBUG: ApiInterceptor -> Token Refresh SUCCESS');

            // Retry the original request with the new token
            final options = err.requestOptions;
            options.headers['Authorization'] = 'bearer $newToken';
            
            final cloneDio = Dio(BaseOptions(baseUrl: ApiEndpoints.baseUrl));
            final retryResponse = await cloneDio.request(
              options.path,
              options: Options(
                method: options.method,
                headers: options.headers,
              ),
              data: options.data,
              queryParameters: options.queryParameters,
            );
            
            return handler.resolve(retryResponse);
          }
        } catch (e) {
          print('DEBUG: ApiInterceptor -> Token Refresh FAILED: $e');
        }
      }

      print('DEBUG: ApiInterceptor -> 401 Detected, clearing tokens and redirecting to login');
      await _tokenManager.clearTokens();
      AppRouter.router.go('/login');
    }
    return handler.next(err);
  }
}
