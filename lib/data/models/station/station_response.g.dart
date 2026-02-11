// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'station_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StationResponse _$StationResponseFromJson(Map<String, dynamic> json) =>
    StationResponse(
      id: (json['id'] as num).toInt(),
      code: json['code'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      city: json['city'] as String,
      region: json['region'] as String,
      country: json['country'] as String,
      phone: json['phone'] as String,
      status: json['status'] as String,
      managerId: (json['managerId'] as num?)?.toInt(),
      managerName: json['managerName'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$StationResponseToJson(StationResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'address': instance.address,
      'city': instance.city,
      'region': instance.region,
      'country': instance.country,
      'phone': instance.phone,
      'status': instance.status,
      'managerId': instance.managerId,
      'managerName': instance.managerName,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

StationListResponse _$StationListResponseFromJson(Map<String, dynamic> json) =>
    StationListResponse(
      id: (json['id'] as num).toInt(),
      code: json['code'] as String,
      name: json['name'] as String,
      city: json['city'] as String,
      region: json['region'] as String,
      status: json['status'] as String,
      managerName: json['managerName'] as String?,
    );

Map<String, dynamic> _$StationListResponseToJson(
        StationListResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'city': instance.city,
      'region': instance.region,
      'status': instance.status,
      'managerName': instance.managerName,
    };
