import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/app_constants.dart';
import '../security/token_manager.dart';

class DioClient {
  late Dio _dio;
  final TokenManager _tokenManager;
  final FlutterSecureStorage _secureStorage;

  DioClient(this._tokenManager) : _secureStorage = const FlutterSecureStorage() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: AppConstants.connectTimeout,
      receiveTimeout: AppConstants.receiveTimeout,
      sendTimeout: AppConstants.sendTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    _setupInterceptors();
  }

  Dio get dio => _dio;

  void _setupInterceptors() {
    // Request interceptor for adding auth token
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Add tenant ID if available
          final tenantId = await _secureStorage.read(key: AppConstants.tenantKey);
          if (tenantId != null) {
            options.headers['X-Tenant-ID'] = tenantId;
          }

          // Add auth token if available
          final token = await _tokenManager.getAccessToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          handler.next(options);
        },
        onError: (error, handler) async {
          // Handle 401 Unauthorized - token refresh
          if (error.response?.statusCode == 401) {
            try {
              final refreshed = await _tokenManager.refreshAccessToken();
              if (refreshed) {
                // Retry the original request with new token
                final newToken = await _tokenManager.getAccessToken();
                if (newToken != null) {
                  error.requestOptions.headers['Authorization'] = 'Bearer $newToken';
                  final response = await _dio.fetch(error.requestOptions);
                  handler.resolve(response);
                  return;
                }
              }
            } catch (e) {
              // Refresh failed, logout user
              await _tokenManager.clearTokens();
            }
          }
          handler.next(error);
        },
      ),
    );

    // Logging interceptor for debug mode
    if (!const bool.fromEnvironment('dart.vm.product')) {
      _dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: true,
          responseHeader: true,
          error: true,
          logPrint: (object) {
            print(object);
          },
        ),
      );
    }
  }

  void updateBaseUrl(String newBaseUrl) {
    _dio.options.baseUrl = newBaseUrl;
  }

  void addInterceptor(Interceptor interceptor) {
    _dio.interceptors.add(interceptor);
  }

  void removeInterceptor(Interceptor interceptor) {
    _dio.interceptors.remove(interceptor);
  }
}
