// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resident_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ResidentListResponse _$ResidentListResponseFromJson(
  Map<String, dynamic> json,
) => _ResidentListResponse(
  residentName: json['resident_name'] as String,
  profile: Profile.fromJson(json['profile'] as Map<String, dynamic>),
  profileDetails: json['profile_details'] == null
      ? null
      : ProfileDetails.fromJson(
          json['profile_details'] as Map<String, dynamic>,
        ),
  residentStatus: $enumDecode(_$ResidentStatusEnumMap, json['resident_status']),
  latestLeaseId: json['latest_lease_id'] as String?,
  latestLeaseStatus: $enumDecodeNullable(
    _$LeaseStatusEnumMap,
    json['latest_lease_status'],
  ),
  latestMoveInId: json['latest_move_in_id'] as String?,
  latestMoveInStatus: $enumDecodeNullable(
    _$LeaseMovementStatusEnumMap,
    json['latest_move_in_status'],
  ),
  currentLeaseId: json['current_lease_id'] as String?,
  currentLeaseEndDate: json['current_lease_end_date'] == null
      ? null
      : DateTime.parse(json['current_lease_end_date'] as String),
  daysToExpiry: (json['days_to_expiry'] as num?)?.toInt(),
  currentUnitId: json['current_unit_id'] as String?,
  currentUnitName: json['current_unit_name'] as String?,
  communityId: json['community_id'] as String?,
  communityName: json['community_name'] as String?,
  activeRenewalId: json['active_renewal_id'] as String?,
  activeRenewalStatus: $enumDecodeNullable(
    _$LeaseRenewalStatusEnumMap,
    json['active_renewal_status'],
  ),
  activeMoveOutId: json['active_move_out_id'] as String?,
  activeMoveOutStatus: $enumDecodeNullable(
    _$LeaseMoveOutStatusEnumMap,
    json['active_move_out_status'],
  ),
);

Map<String, dynamic> _$ResidentListResponseToJson(
  _ResidentListResponse instance,
) => <String, dynamic>{
  'resident_name': instance.residentName,
  'profile': instance.profile,
  'profile_details': instance.profileDetails,
  'resident_status': _$ResidentStatusEnumMap[instance.residentStatus]!,
  'latest_lease_id': instance.latestLeaseId,
  'latest_lease_status': _$LeaseStatusEnumMap[instance.latestLeaseStatus],
  'latest_move_in_id': instance.latestMoveInId,
  'latest_move_in_status':
      _$LeaseMovementStatusEnumMap[instance.latestMoveInStatus],
  'current_lease_id': instance.currentLeaseId,
  'current_lease_end_date': instance.currentLeaseEndDate?.toIso8601String(),
  'days_to_expiry': instance.daysToExpiry,
  'current_unit_id': instance.currentUnitId,
  'current_unit_name': instance.currentUnitName,
  'community_id': instance.communityId,
  'community_name': instance.communityName,
  'active_renewal_id': instance.activeRenewalId,
  'active_renewal_status':
      _$LeaseRenewalStatusEnumMap[instance.activeRenewalStatus],
  'active_move_out_id': instance.activeMoveOutId,
  'active_move_out_status':
      _$LeaseMoveOutStatusEnumMap[instance.activeMoveOutStatus],
};

const _$ResidentStatusEnumMap = {
  ResidentStatus.invited: 'invited',
  ResidentStatus.onboarding: 'onboarding',
  ResidentStatus.current: 'current',
  ResidentStatus.exited: 'exited',
};

const _$LeaseStatusEnumMap = {
  LeaseStatus.draft: 'draft',
  LeaseStatus.awaitingMoveIn: 'awaiting_move_in',
  LeaseStatus.scheduled: 'scheduled',
  LeaseStatus.active: 'active',
  LeaseStatus.endingSoon: 'ending_soon',
  LeaseStatus.expired: 'expired',
  LeaseStatus.terminated: 'terminated',
  LeaseStatus.cancelled: 'cancelled',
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

const _$LeaseRenewalStatusEnumMap = {
  LeaseRenewalStatus.proposalSent: 'proposal_sent',
  LeaseRenewalStatus.responseOverdue: 'response_overdue',
  LeaseRenewalStatus.confirmed: 'confirmed',
  LeaseRenewalStatus.termsShared: 'terms_shared',
  LeaseRenewalStatus.tenantAccepted: 'tenant_accepted',
  LeaseRenewalStatus.completed: 'completed',
  LeaseRenewalStatus.movedOut: 'moved_out',
  LeaseRenewalStatus.cancelled: 'cancelled',
};

const _$LeaseMoveOutStatusEnumMap = {
  LeaseMoveOutStatus.confirmed: 'confirmed',
  LeaseMoveOutStatus.inspected: 'inspected',
  LeaseMoveOutStatus.settled: 'settled',
  LeaseMoveOutStatus.completed: 'completed',
  LeaseMoveOutStatus.cancelled: 'cancelled',
};
