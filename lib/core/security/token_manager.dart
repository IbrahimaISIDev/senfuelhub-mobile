import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:dio/dio.dart';
import '../constants/app_constants.dart';
import '../../data/models/auth/login_response.dart';
import '../../data/models/auth/refresh_token_request.dart';

class TokenManager {
  final FlutterSecureStorage _secureStorage;
  final Dio _dio;

  TokenManager(this._dio) : _secureStorage = const FlutterSecureStorage();

  Future<String?> getAccessToken() async {
    return await _secureStorage.read(key: AppConstants.accessTokenKey);
  }

  Future<String?> getRefreshToken() async {
    return await _secureStorage.read(key: AppConstants.refreshTokenKey);
  }

  Future<void> saveTokens(LoginResponse response) async {
    await _secureStorage.write(
      key: AppConstants.accessTokenKey,
      value: response.accessToken,
    );
    if (response.refreshToken != null) {
      await _secureStorage.write(
        key: AppConstants.refreshTokenKey,
        value: response.refreshToken,
      );
    }
  }

  Future<bool> refreshAccessToken() async {
    try {
      final refreshToken = await getRefreshToken();
      if (refreshToken == null) return false;

      final response = await _dio.post(
        '${AppConstants.apiBaseUrl}/auth/refresh',
        data: RefreshTokenRequest(refreshToken: refreshToken).toJson(),
      );

      if (response.statusCode == 200) {
        final loginResponse = LoginResponse.fromJson(response.data);
        await saveTokens(loginResponse);
        return true;
      }
    } catch (e) {
      print('Token refresh failed: $e');
    }
    return false;
  }

  Future<void> clearTokens() async {
    await _secureStorage.delete(key: AppConstants.accessTokenKey);
    await _secureStorage.delete(key: AppConstants.refreshTokenKey);
    await _secureStorage.delete(key: AppConstants.userKey);
    await _secureStorage.delete(key: AppConstants.tenantKey);
    await _secureStorage.delete(key: AppConstants.stationKey);
  }

  Future<bool> isTokenValid() async {
    final token = await getAccessToken();
    if (token == null) return false;

    try {
      // Simple JWT token validation (check expiration)
      final parts = token.split('.');
      if (parts.length != 3) return false;

      final payload = parts[1];
      final normalized = base64.normalize(payload);
      final decoded = utf8.decode(base64.decode(normalized));
      final payloadMap = json.decode(decoded);

      if (payloadMap['exp'] != null) {
        final expiration = payloadMap['exp'] * 1000; // Convert to milliseconds
        final now = DateTime.now().millisecondsSinceEpoch;
        return now < expiration;
      }
    } catch (e) {
      print('Token validation failed: $e');
      return false;
    }

    return true;
  }

  Future<String?> getCurrentUserId() async {
    final userJson = await _secureStorage.read(key: AppConstants.userKey);
    if (userJson != null) {
      final user = json.decode(userJson);
      return user['id']?.toString();
    }
    return null;
  }

  Future<String?> getCurrentTenantId() async {
    return await _secureStorage.read(key: AppConstants.tenantKey);
  }

  Future<void> saveUserInfo(Map<String, dynamic> user) async {
    await _secureStorage.write(
      key: AppConstants.userKey,
      value: json.encode(user),
    );
  }

  Future<void> saveTenantInfo(String tenantId) async {
    await _secureStorage.write(
      key: AppConstants.tenantKey,
      value: tenantId,
    );
  }

  Future<void> saveStationInfo(Map<String, dynamic> station) async {
    await _secureStorage.write(
      key: AppConstants.stationKey,
      value: json.encode(station),
    );
  }

  Future<Map<String, dynamic>?> getUserInfo() async {
    final userJson = await _secureStorage.read(key: AppConstants.userKey);
    if (userJson != null) {
      return json.decode(userJson);
    }
    return null;
  }

  Future<Map<String, dynamic>?> getStationInfo() async {
    final stationJson = await _secureStorage.read(key: AppConstants.stationKey);
    if (stationJson != null) {
      return json.decode(stationJson);
    }
    return null;
  }
}
