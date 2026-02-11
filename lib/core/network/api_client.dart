import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../constants/app_constants.dart';
import '../../data/models/auth/login_request.dart';
import '../../data/models/auth/login_response.dart';
import '../../data/models/auth/refresh_token_request.dart';
import '../../data/models/station/station_response.dart';
import '../../data/models/common/paginated_response.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: AppConstants.apiBaseUrl)
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  // Authentication endpoints
  @POST('/auth/login')
  Future<LoginResponse> login(@Body() LoginRequest request);

  @POST('/auth/refresh')
  Future<LoginResponse> refreshToken(@Body() RefreshTokenRequest request);

  @POST('/auth/logout')
  Future<void> logout(@Body() RefreshTokenRequest request);

  @POST('/auth/logout-all')
  Future<void> logoutAll();

  // Station endpoints
  @GET('/stations')
  Future<PaginatedResponse<StationResponse>> getStations(
    @Query('page') int page,
    @Query('size') int size,
    @Query('sortBy') String? sortBy,
    @Query('sortDirection') String? sortDirection,
  );

  @GET('/stations/{id}')
  Future<StationResponse> getStationById(@Path('id') int id);

  @GET('/stations/code/{code}')
  Future<StationResponse> getStationByCode(@Path('code') String code);

  @GET('/stations/city/{city}')
  Future<List<StationResponse>> getStationsByCity(@Path('city') String city);

  @GET('/stations/status/{status}')
  Future<List<StationResponse>> getStationsByStatus(@Path('status') String status);

  // User endpoints
  @GET('/users/me')
  Future<dynamic> getCurrentUser();

  // Pump endpoints
  @GET('/pumps')
  Future<PaginatedResponse<dynamic>> getPumps(
    @Query('page') int page,
    @Query('size') int size,
    @Query('stationId') int? stationId,
  );

  // Tank endpoints
  @GET('/tanks')
  Future<PaginatedResponse<dynamic>> getTanks(
    @Query('page') int page,
    @Query('size') int size,
    @Query('stationId') int? stationId,
  );

  // Transaction endpoints
  @GET('/transactions')
  Future<PaginatedResponse<dynamic>> getTransactions(
    @Query('page') int page,
    @Query('size') int size,
    @Query('stationId') int? stationId,
    @Query('startDate') String? startDate,
    @Query('endDate') String? endDate,
  );

  // Report endpoints
  @GET('/reports/daily')
  Future<dynamic> getDailyReport(
    @Query('date') String date,
    @Query('stationId') int? stationId,
  );

  @GET('/reports/monthly')
  Future<dynamic> getMonthlyReport(
    @Query('month') String month,
    @Query('year') int year,
    @Query('stationId') int? stationId,
  );
}
