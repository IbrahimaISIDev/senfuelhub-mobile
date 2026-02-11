import 'package:json_annotation/json_annotation.dart';

part 'login_response.g.dart';

@JsonSerializable()
class LoginResponse {
  @JsonKey(name: 'accessToken')
  final String accessToken;

  @JsonKey(name: 'refreshToken')
  final String? refreshToken;

  final User user;

  @JsonKey(name: 'mustChangePassword')
  final bool mustChangePassword;

  LoginResponse({
    required this.accessToken,
    this.refreshToken,
    required this.user,
    required this.mustChangePassword,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}

@JsonSerializable()
class User {
  final String id;
  final String username;
  final String email;
  @JsonKey(name: 'firstName')
  final String firstName;
  @JsonKey(name: 'lastName')
  final String lastName;
  final String phone;
  final String status;
  final List<String> roles;
  @JsonKey(name: 'tenantId')
  final String? tenantId;
  @JsonKey(name: 'stationId')
  final int? stationId;
  @JsonKey(name: 'stationName')
  final String? stationName;
  @JsonKey(name: 'mustChangePassword')
  final bool mustChangePassword;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.status,
    required this.roles,
    this.tenantId,
    this.stationId,
    this.stationName,
    required this.mustChangePassword,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(json);

  String get fullName => '$firstName $lastName';

  bool get isAdmin => roles.contains('ROLE_TENANT_ADMIN') || roles.contains('ROLE_PLATFORM_ADMIN');

  bool get isManager => roles.contains('ROLE_MANAGER');

  bool get isEmployee => roles.contains('ROLE_EMPLOYEE');
}
