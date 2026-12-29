// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lease_co_occupant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaseCoOccupant _$LeaseCoOccupantFromJson(Map<String, dynamic> json) =>
    _LeaseCoOccupant(
      id: json['id'] as String?,
      leaseId: json['lease_id'] as String?,
      movementId: json['movement_id'] as String?,
      name: json['name'] as String,
      relationship: json['relationship'] as String?,
      phone: json['phone'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$LeaseCoOccupantToJson(_LeaseCoOccupant instance) =>
    <String, dynamic>{
      'id': instance.id,
      'lease_id': instance.leaseId,
      'movement_id': instance.movementId,
      'name': instance.name,
      'relationship': instance.relationship,
      'phone': instance.phone,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
