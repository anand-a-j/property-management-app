// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lease_renewal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaseRenewal _$LeaseRenewalFromJson(Map<String, dynamic> json) =>
    _LeaseRenewal(
      id: json['id'] as String,
      orgId: json['org_id'] as String,
      currentLeaseId: json['current_lease_id'] as String,
      newLeaseId: json['new_lease_id'] as String?,
      unitId: json['unit_id'] as String,
      residentId: json['resident_id'] as String,
      status:
          $enumDecodeNullable(_$LeaseRenewalStatusEnumMap, json['status']) ??
          LeaseRenewalStatus.proposalSent,
      currentRent: (json['current_rent'] as num).toDouble(),
      proposedRent: (json['proposed_rent'] as num).toDouble(),
      proposalSentAt: DateTime.parse(json['proposal_sent_at'] as String),
      proposalNotes: json['proposal_notes'] as String?,
      confirmationDeadline: DateTime.parse(
        json['confirmation_deadline'] as String,
      ),
      tenantDecision: json['tenant_decision'] as String?,
      tenantDecidedAt: json['tenant_decided_at'] == null
          ? null
          : DateTime.parse(json['tenant_decided_at'] as String),
      termsAcceptedAt: json['terms_accepted_at'] == null
          ? null
          : DateTime.parse(json['terms_accepted_at'] as String),
      paymentTermsAcceptedAt: json['payment_terms_accepted_at'] == null
          ? null
          : DateTime.parse(json['payment_terms_accepted_at'] as String),
      rulesAcceptedAt: json['rules_accepted_at'] == null
          ? null
          : DateTime.parse(json['rules_accepted_at'] as String),
      chequeNumber: json['cheque_number'] as String?,
      chequeBankName: json['cheque_bank_name'] as String?,
      chequeDate: json['cheque_date'] == null
          ? null
          : DateTime.parse(json['cheque_date'] as String),
      chequeAmount: (json['cheque_amount'] as num?)?.toDouble(),
      chequeCopyPath: json['cheque_copy_path'] as String?,
      chequeSubmittedAt: json['cheque_submitted_at'] == null
          ? null
          : DateTime.parse(json['cheque_submitted_at'] as String),
      createdBy: json['created_by'] as String?,
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      currentLease: json['current_lease'] == null
          ? null
          : Lease.fromJson(json['current_lease'] as Map<String, dynamic>),
      newLease: json['new_lease'] == null
          ? null
          : Lease.fromJson(json['new_lease'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LeaseRenewalToJson(_LeaseRenewal instance) =>
    <String, dynamic>{
      'id': instance.id,
      'org_id': instance.orgId,
      'current_lease_id': instance.currentLeaseId,
      'new_lease_id': instance.newLeaseId,
      'unit_id': instance.unitId,
      'resident_id': instance.residentId,
      'status': _$LeaseRenewalStatusEnumMap[instance.status]!,
      'current_rent': instance.currentRent,
      'proposed_rent': instance.proposedRent,
      'proposal_sent_at': instance.proposalSentAt.toIso8601String(),
      'proposal_notes': instance.proposalNotes,
      'confirmation_deadline': instance.confirmationDeadline.toIso8601String(),
      'tenant_decision': instance.tenantDecision,
      'tenant_decided_at': instance.tenantDecidedAt?.toIso8601String(),
      'terms_accepted_at': instance.termsAcceptedAt?.toIso8601String(),
      'payment_terms_accepted_at': instance.paymentTermsAcceptedAt
          ?.toIso8601String(),
      'rules_accepted_at': instance.rulesAcceptedAt?.toIso8601String(),
      'cheque_number': instance.chequeNumber,
      'cheque_bank_name': instance.chequeBankName,
      'cheque_date': instance.chequeDate?.toIso8601String(),
      'cheque_amount': instance.chequeAmount,
      'cheque_copy_path': instance.chequeCopyPath,
      'cheque_submitted_at': instance.chequeSubmittedAt?.toIso8601String(),
      'created_by': instance.createdBy,
      'completed_at': instance.completedAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'current_lease': instance.currentLease?.toJson(),
      'new_lease': instance.newLease?.toJson(),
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
