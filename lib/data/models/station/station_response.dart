import 'package:json_annotation/json_annotation.dart';

part 'station_response.g.dart';

@JsonSerializable()
class StationResponse {
  final int id;
  final String code;
  final String name;
  final String address;
  final String city;
  final String region;
  final String country;
  final String phone;
  final String status;
  @JsonKey(name: 'managerId')
  final int? managerId;
  @JsonKey(name: 'managerName')
  final String? managerName;
  @JsonKey(name: 'createdAt')
  final DateTime createdAt;
  @JsonKey(name: 'updatedAt')
  final DateTime updatedAt;

  StationResponse({
    required this.id,
    required this.code,
    required this.name,
    required this.address,
    required this.city,
    required this.region,
    required this.country,
    required this.phone,
    required this.status,
    this.managerId,
    this.managerName,
    required this.createdAt,
    required this.updatedAt,
  });

  factory StationResponse.fromJson(Map<String, dynamic> json) =>
      _$StationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$StationResponseToJson(this);

  String get fullAddress => '$address, $city, $region, $country';

  bool get isActive => status.toUpperCase() == 'ACTIVE';

  bool get isInactive => status.toUpperCase() == 'INACTIVE';

  bool get isMaintenance => status.toUpperCase() == 'MAINTENANCE';
}

@JsonSerializable()
class StationListResponse {
  final int id;
  final String code;
  final String name;
  final String city;
  final String region;
  final String status;
  @JsonKey(name: 'managerName')
  final String? managerName;

  StationListResponse({
    required this.id,
    required this.code,
    required this.name,
    required this.city,
    required this.region,
    required this.status,
    this.managerName,
  });

  factory StationListResponse.fromJson(Map<String, dynamic> json) =>
      _$StationListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$StationListResponseToJson(this);
}
