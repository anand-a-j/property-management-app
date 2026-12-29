// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lease_movement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaseMovement _$LeaseMovementFromJson(Map<String, dynamic> json) =>
    _LeaseMovement(
      id: json['id'] as String,
      leaseId: json['lease_id'] as String,
      movementType: $enumDecode(
        _$LeaseMovementTypeEnumMap,
        json['movement_type'],
      ),
      status:
          $enumDecodeNullable(_$LeaseMovementStatusEnumMap, json['status']) ??
          LeaseMovementStatus.notStarted,
      requestedBy: json['requested_by'] as String,
      requestedAt: DateTime.parse(json['requested_at'] as String),
      invitedAt: json['invited_at'] == null
          ? null
          : DateTime.parse(json['invited_at'] as String),
      onboardingSubmittedAt: json['onboarding_submitted_at'] == null
          ? null
          : DateTime.parse(json['onboarding_submitted_at'] as String),
      leaseReviewedAt: json['lease_reviewed_at'] == null
          ? null
          : DateTime.parse(json['lease_reviewed_at'] as String),
      rulesAccepted: json['rules_accepted'] as bool? ?? false,
      hasVehicle: json['has_vehicle'] as bool? ?? false,
      accessCardsCount: (json['access_cards_count'] as num?)?.toInt(),
      preferredMoveInAt: json['preferred_move_in_at'] == null
          ? null
          : DateTime.parse(json['preferred_move_in_at'] as String),
      moveInDetailsSubmittedAt: json['move_in_details_submitted_at'] == null
          ? null
          : DateTime.parse(json['move_in_details_submitted_at'] as String),
      managerReviewedBy: json['manager_reviewed_by'] as String?,
      managerReviewedAt: json['manager_reviewed_at'] == null
          ? null
          : DateTime.parse(json['manager_reviewed_at'] as String),
      managerRejectionReason: json['manager_rejection_reason'] as String?,
      securityReviewedBy: json['security_reviewed_by'] as String?,
      securityReviewedAt: json['security_reviewed_at'] == null
          ? null
          : DateTime.parse(json['security_reviewed_at'] as String),
      securityRejectionReason: json['security_rejection_reason'] as String?,
      moveInFinalApprovedBy: json['move_in_final_approved_by'] as String?,
      moveInFinalApprovedAt: json['move_in_final_approved_at'] == null
          ? null
          : DateTime.parse(json['move_in_final_approved_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      coOccupants:
          (json['co_occupants'] as List<dynamic>?)
              ?.map((e) => LeaseCoOccupant.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      vehicles:
          (json['vehicles'] as List<dynamic>?)
              ?.map((e) => LeaseVehicle.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$LeaseMovementToJson(
  _LeaseMovement instance,
) => <String, dynamic>{
  'id': instance.id,
  'lease_id': instance.leaseId,
  'movement_type': _$LeaseMovementTypeEnumMap[instance.movementType]!,
  'status': _$LeaseMovementStatusEnumMap[instance.status]!,
  'requested_by': instance.requestedBy,
  'requested_at': instance.requestedAt.toIso8601String(),
  'invited_at': instance.invitedAt?.toIso8601String(),
  'onboarding_submitted_at': instance.onboardingSubmittedAt?.toIso8601String(),
  'lease_reviewed_at': instance.leaseReviewedAt?.toIso8601String(),
  'rules_accepted': instance.rulesAccepted,
  'has_vehicle': instance.hasVehicle,
  'access_cards_count': instance.accessCardsCount,
  'preferred_move_in_at': instance.preferredMoveInAt?.toIso8601String(),
  'move_in_details_submitted_at': instance.moveInDetailsSubmittedAt
      ?.toIso8601String(),
  'manager_reviewed_by': instance.managerReviewedBy,
  'manager_reviewed_at': instance.managerReviewedAt?.toIso8601String(),
  'manager_rejection_reason': instance.managerRejectionReason,
  'security_reviewed_by': instance.securityReviewedBy,
  'security_reviewed_at': instance.securityReviewedAt?.toIso8601String(),
  'security_rejection_reason': instance.securityRejectionReason,
  'move_in_final_approved_by': instance.moveInFinalApprovedBy,
  'move_in_final_approved_at': instance.moveInFinalApprovedAt
      ?.toIso8601String(),
  'completed_at': instance.completedAt?.toIso8601String(),
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
  'co_occupants': instance.coOccupants.map((e) => e.toJson()).toList(),
  'vehicles': instance.vehicles.map((e) => e.toJson()).toList(),
};

const _$LeaseMovementTypeEnumMap = {
  LeaseMovementType.moveIn: 'move_in',
  LeaseMovementType.moveOut: 'move_out',
};

const _$LeaseMovementStatusEnumMap = {
  LeaseMovementStatus.notStarted: 'not_started',
  LeaseMovementStatus.inProgress: 'in_progress',
  LeaseMovementStatus.submitted: 'submitted',
  LeaseMovementStatus.approved: 'approved',
  LeaseMovementStatus.securityApproved: 'security_approved',
  LeaseMovementStatus.rejected: 'rejected',
  LeaseMovementStatus.completed: 'completed',
  LeaseMovementStatus.cancelled: 'cancelled',
};
