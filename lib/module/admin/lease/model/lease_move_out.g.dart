// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lease_move_out.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaseMoveOut _$LeaseMoveOutFromJson(Map<String, dynamic> json) =>
    _LeaseMoveOut(
      id: json['id'] as String,
      orgId: json['org_id'] as String,
      leaseId: json['lease_id'] as String,
      unitId: json['unit_id'] as String,
      residentId: json['resident_id'] as String,
      renewalId: json['renewal_id'] as String?,
      status:
          $enumDecodeNullable(_$LeaseMoveOutStatusEnumMap, json['status']) ??
          LeaseMoveOutStatus.confirmed,
      decisionRecordedAt: DateTime.parse(
        json['decision_recorded_at'] as String,
      ),
      reason: json['reason'] as String?,
      initiatedBy: json['initiated_by'] as String?,
      inspectionDate: json['inspection_date'] == null
          ? null
          : DateTime.parse(json['inspection_date'] as String),
      inspectorName: json['inspector_name'] as String?,
      inspectorId: json['inspector_id'] as String?,
      damageFound: json['damage_found'] as bool? ?? false,
      damageDescription: json['damage_description'] as String?,
      allKeysAndAccessItemsReturned:
          json['all_keys_and_access_items_returned'] as bool? ?? false,
      inspectionNotes: json['inspection_notes'] as String?,
      inspectionReportPath: json['inspection_report_path'] as String?,
      inspectionPhotoPaths:
          (json['inspection_photo_paths'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      inspectionCompletedAt: json['inspection_completed_at'] == null
          ? null
          : DateTime.parse(json['inspection_completed_at'] as String),
      securityDepositAmount:
          (json['security_deposit_amount'] as num?)?.toDouble() ?? 0,
      deductionsAmount: (json['deductions_amount'] as num?)?.toDouble() ?? 0,
      deductionsNotes: json['deductions_notes'] as String?,
      outstandingDuesAmount:
          (json['outstanding_dues_amount'] as num?)?.toDouble() ?? 0,
      refundableAmount: (json['refundable_amount'] as num?)?.toDouble() ?? 0,
      refundApprovedBy: json['refund_approved_by'] as String?,
      refundApprovedAt: json['refund_approved_at'] == null
          ? null
          : DateTime.parse(json['refund_approved_at'] as String),
      refundStatus:
          $enumDecodeNullable(
            _$DepositRefundStatusEnumMap,
            json['refund_status'],
          ) ??
          DepositRefundStatus.pending,
      refundReference: json['refund_reference'] as String?,
      refundProcessedAt: json['refund_processed_at'] == null
          ? null
          : DateTime.parse(json['refund_processed_at'] as String),
      closedAt: json['closed_at'] == null
          ? null
          : DateTime.parse(json['closed_at'] as String),
      closedBy: json['closed_by'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$LeaseMoveOutToJson(
  _LeaseMoveOut instance,
) => <String, dynamic>{
  'id': instance.id,
  'org_id': instance.orgId,
  'lease_id': instance.leaseId,
  'unit_id': instance.unitId,
  'resident_id': instance.residentId,
  'renewal_id': instance.renewalId,
  'status': _$LeaseMoveOutStatusEnumMap[instance.status]!,
  'decision_recorded_at': instance.decisionRecordedAt.toIso8601String(),
  'reason': instance.reason,
  'initiated_by': instance.initiatedBy,
  'inspection_date': instance.inspectionDate?.toIso8601String(),
  'inspector_name': instance.inspectorName,
  'inspector_id': instance.inspectorId,
  'damage_found': instance.damageFound,
  'damage_description': instance.damageDescription,
  'all_keys_and_access_items_returned': instance.allKeysAndAccessItemsReturned,
  'inspection_notes': instance.inspectionNotes,
  'inspection_report_path': instance.inspectionReportPath,
  'inspection_photo_paths': instance.inspectionPhotoPaths,
  'inspection_completed_at': instance.inspectionCompletedAt?.toIso8601String(),
  'security_deposit_amount': instance.securityDepositAmount,
  'deductions_amount': instance.deductionsAmount,
  'deductions_notes': instance.deductionsNotes,
  'outstanding_dues_amount': instance.outstandingDuesAmount,
  'refundable_amount': instance.refundableAmount,
  'refund_approved_by': instance.refundApprovedBy,
  'refund_approved_at': instance.refundApprovedAt?.toIso8601String(),
  'refund_status': _$DepositRefundStatusEnumMap[instance.refundStatus]!,
  'refund_reference': instance.refundReference,
  'refund_processed_at': instance.refundProcessedAt?.toIso8601String(),
  'closed_at': instance.closedAt?.toIso8601String(),
  'closed_by': instance.closedBy,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
};

const _$LeaseMoveOutStatusEnumMap = {
  LeaseMoveOutStatus.confirmed: 'confirmed',
  LeaseMoveOutStatus.inspected: 'inspected',
  LeaseMoveOutStatus.settled: 'settled',
  LeaseMoveOutStatus.completed: 'completed',
  LeaseMoveOutStatus.cancelled: 'cancelled',
};

const _$DepositRefundStatusEnumMap = {
  DepositRefundStatus.pending: 'pending',
  DepositRefundStatus.approved: 'approved',
  DepositRefundStatus.processed: 'processed',
};
