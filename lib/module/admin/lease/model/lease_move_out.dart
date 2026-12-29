import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enum/lease_move_out_status.dart';
import '../../../../core/utils/lease_lifecycle_helper.dart';

part 'lease_move_out.freezed.dart';
part 'lease_move_out.g.dart';

@freezed
abstract class LeaseMoveOut with _$LeaseMoveOut {
  const factory LeaseMoveOut({
    required String id,
    @JsonKey(name: 'org_id') required String orgId,
    @JsonKey(name: 'lease_id') required String leaseId,
    @JsonKey(name: 'unit_id') required String unitId,
    @JsonKey(name: 'resident_id') required String residentId,
    @JsonKey(name: 'renewal_id') String? renewalId,

    @Default(LeaseMoveOutStatus.confirmed) LeaseMoveOutStatus status,

    @JsonKey(name: 'decision_recorded_at') required DateTime decisionRecordedAt,
    String? reason,
    @JsonKey(name: 'initiated_by') String? initiatedBy,

    // Step 2: Property Inspection (Simplified MVP)
    @JsonKey(name: 'inspection_date') DateTime? inspectionDate,
    @JsonKey(name: 'inspector_name') String? inspectorName,
    @JsonKey(name: 'inspector_id') String? inspectorId,
    @JsonKey(name: 'damage_found') @Default(false) bool damageFound,
    @JsonKey(name: 'damage_description') String? damageDescription,
    @JsonKey(name: 'all_keys_and_access_items_returned')
    @Default(false)
    bool allKeysAndAccessItemsReturned,
    @JsonKey(name: 'inspection_notes') String? inspectionNotes,
    @JsonKey(name: 'inspection_report_path') String? inspectionReportPath,
    @JsonKey(name: 'inspection_photo_paths')
    @Default([])
    List<String> inspectionPhotoPaths,
    @JsonKey(name: 'inspection_completed_at') DateTime? inspectionCompletedAt,

    // Step 3: Security Deposit Settlement
    @JsonKey(name: 'security_deposit_amount')
    @Default(0)
    double securityDepositAmount,
    @JsonKey(name: 'deductions_amount') @Default(0) double deductionsAmount,
    @JsonKey(name: 'deductions_notes') String? deductionsNotes,
    @JsonKey(name: 'outstanding_dues_amount')
    @Default(0)
    double outstandingDuesAmount,
    @JsonKey(name: 'refundable_amount') @Default(0) double refundableAmount,
    @JsonKey(name: 'refund_approved_by') String? refundApprovedBy,
    @JsonKey(name: 'refund_approved_at') DateTime? refundApprovedAt,
    @JsonKey(name: 'refund_status')
    @Default(DepositRefundStatus.pending)
    DepositRefundStatus refundStatus,
    @JsonKey(name: 'refund_reference') String? refundReference,
    @JsonKey(name: 'refund_processed_at') DateTime? refundProcessedAt,

    // Step 4: Closure
    @JsonKey(name: 'closed_at') DateTime? closedAt,
    @JsonKey(name: 'closed_by') String? closedBy,

    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _LeaseMoveOut;

  factory LeaseMoveOut.fromJson(Map<String, dynamic> json) =>
      _$LeaseMoveOutFromJson(json);
}

extension LeaseMoveOutX on LeaseMoveOut {
  bool get isInspectionCompleted => inspectionCompletedAt != null;

  bool get isDepositApprovedOrProcessed =>
      refundStatus == DepositRefundStatus.approved ||
      refundStatus == DepositRefundStatus.processed;

  bool get canCloseLease =>
      status != LeaseMoveOutStatus.completed &&
      status != LeaseMoveOutStatus.cancelled &&
      isInspectionCompleted;

  bool get hasPendingDepositReturn =>
      securityDepositAmount > 0 &&
      refundStatus != DepositRefundStatus.processed;

  double get computedRefundable =>
      LeaseLifecycleHelper.calculateRefundableDeposit(
        securityDeposit: securityDepositAmount,
        approvedDeductions: deductionsAmount,
        outstandingDues: outstandingDuesAmount,
      );
}
