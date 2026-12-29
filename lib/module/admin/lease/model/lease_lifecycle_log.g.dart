// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lease_lifecycle_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaseLifecycleLog _$LeaseLifecycleLogFromJson(Map<String, dynamic> json) =>
    _LeaseLifecycleLog(
      id: json['id'] as String,
      orgId: json['org_id'] as String,
      leaseId: json['lease_id'] as String,
      actorId: json['actor_id'] as String?,
      action: json['action'] as String,
      details: json['details'] as Map<String, dynamic>? ?? const {},
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$LeaseLifecycleLogToJson(_LeaseLifecycleLog instance) =>
    <String, dynamic>{
      'id': instance.id,
      'org_id': instance.orgId,
      'lease_id': instance.leaseId,
      'actor_id': instance.actorId,
      'action': instance.action,
      'details': instance.details,
      'created_at': instance.createdAt.toIso8601String(),
    };
