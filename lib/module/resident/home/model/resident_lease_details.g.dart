// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resident_lease_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ResidentLeaseDetails _$ResidentLeaseDetailsFromJson(
  Map<String, dynamic> json,
) => _ResidentLeaseDetails(
  leaseId: json['lease_id'] as String,
  leaseNumber: json['lease_number'] as String,
  leaseUrl: json['lease_url'] as String?,
  residentId: json['resident_id'] as String,
  previousLeaseId: json['previous_lease_id'] as String?,
  leaseStatus: $enumDecode(_$LeaseStatusEnumMap, json['lease_status']),
  startDate: DateTime.parse(json['start_date'] as String),
  endDate: DateTime.parse(json['end_date'] as String),
  annualRent: (json['annual_rent'] as num).toDouble(),
  securityDeposit: (json['security_deposit'] as num).toDouble(),
  paymentFrequency: json['payment_frequency'] as String,
  numberOfCheques: (json['number_of_cheques'] as num).toInt(),
  leaseDescription: json['lease_description'] as String?,
  unitId: json['unit_id'] as String,
  unitName: json['unit_name'] as String,
  communityId: json['community_id'] as String,
  communityName: json['community_name'] as String,
  moveInId: json['move_in_id'] as String?,
  moveInStatus: $enumDecodeNullable(
    _$LeaseMovementStatusEnumMap,
    json['move_in_status'],
  ),
  managerRejectionReason: json['manager_rejection_reason'] as String?,
  onboardingSubmittedAt: json['onboarding_submitted_at'] == null
      ? null
      : DateTime.parse(json['onboarding_submitted_at'] as String),
  preferredMoveInAt: json['preferred_move_in_at'] == null
      ? null
      : DateTime.parse(json['preferred_move_in_at'] as String),
  moveInDetailsSubmittedAt: json['move_in_details_submitted_at'] == null
      ? null
      : DateTime.parse(json['move_in_details_submitted_at'] as String),
  activeRenewalId: json['active_renewal_id'] as String?,
  activeRenewalStatus: $enumDecodeNullable(
    _$LeaseRenewalStatusEnumMap,
    json['active_renewal_status'],
  ),
  renewalProposedRent: (json['renewal_proposed_rent'] as num?)?.toDouble(),
  renewalConfirmationDeadline: json['renewal_confirmation_deadline'] == null
      ? null
      : DateTime.parse(json['renewal_confirmation_deadline'] as String),
  renewalNewLeaseId: json['renewal_new_lease_id'] as String?,
  activeMoveOutId: json['active_move_out_id'] as String?,
  activeMoveOutStatus: $enumDecodeNullable(
    _$LeaseMoveOutStatusEnumMap,
    json['active_move_out_status'],
  ),
);

Map<String, dynamic> _$ResidentLeaseDetailsToJson(
  _ResidentLeaseDetails instance,
) => <String, dynamic>{
  'lease_id': instance.leaseId,
  'lease_number': instance.leaseNumber,
  'lease_url': instance.leaseUrl,
  'resident_id': instance.residentId,
  'previous_lease_id': instance.previousLeaseId,
  'lease_status': _$LeaseStatusEnumMap[instance.leaseStatus]!,
  'start_date': instance.startDate.toIso8601String(),
  'end_date': instance.endDate.toIso8601String(),
  'annual_rent': instance.annualRent,
  'security_deposit': instance.securityDeposit,
  'payment_frequency': instance.paymentFrequency,
  'number_of_cheques': instance.numberOfCheques,
  'lease_description': instance.leaseDescription,
  'unit_id': instance.unitId,
  'unit_name': instance.unitName,
  'community_id': instance.communityId,
  'community_name': instance.communityName,
  'move_in_id': instance.moveInId,
  'move_in_status': _$LeaseMovementStatusEnumMap[instance.moveInStatus],
  'manager_rejection_reason': instance.managerRejectionReason,
  'onboarding_submitted_at': instance.onboardingSubmittedAt?.toIso8601String(),
  'preferred_move_in_at': instance.preferredMoveInAt?.toIso8601String(),
  'move_in_details_submitted_at': instance.moveInDetailsSubmittedAt
      ?.toIso8601String(),
  'active_renewal_id': instance.activeRenewalId,
  'active_renewal_status':
      _$LeaseRenewalStatusEnumMap[instance.activeRenewalStatus],
  'renewal_proposed_rent': instance.renewalProposedRent,
  'renewal_confirmation_deadline': instance.renewalConfirmationDeadline
      ?.toIso8601String(),
  'renewal_new_lease_id': instance.renewalNewLeaseId,
  'active_move_out_id': instance.activeMoveOutId,
  'active_move_out_status':
      _$LeaseMoveOutStatusEnumMap[instance.activeMoveOutStatus],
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
