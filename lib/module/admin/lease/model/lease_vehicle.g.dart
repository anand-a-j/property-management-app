// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lease_vehicle.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaseVehicle _$LeaseVehicleFromJson(Map<String, dynamic> json) =>
    _LeaseVehicle(
      id: json['id'] as String?,
      leaseId: json['lease_id'] as String?,
      movementId: json['movement_id'] as String?,
      vehicleType: json['vehicle_type'] as String,
      registrationNumber: json['registration_number'] as String,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$LeaseVehicleToJson(_LeaseVehicle instance) =>
    <String, dynamic>{
      'id': instance.id,
      'lease_id': instance.leaseId,
      'movement_id': instance.movementId,
      'vehicle_type': instance.vehicleType,
      'registration_number': instance.registrationNumber,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
