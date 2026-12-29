import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enum/lease_renewal_status.dart';
import '../../../../core/utils/lease_lifecycle_helper.dart';
import '../../../../core/utils/payment_schedule_preview.dart';
import 'lease.dart';
import 'payment_schedule_item.dart';

part 'lease_renewal.freezed.dart';
part 'lease_renewal.g.dart';

@freezed
abstract class LeaseRenewal with _$LeaseRenewal {
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory LeaseRenewal({
    required String id,
    @JsonKey(name: 'org_id') required String orgId,
    @JsonKey(name: 'current_lease_id') required String currentLeaseId,
    @JsonKey(name: 'new_lease_id') String? newLeaseId,
    @JsonKey(name: 'unit_id') required String unitId,
    @JsonKey(name: 'resident_id') required String residentId,

    @Default(LeaseRenewalStatus.proposalSent) LeaseRenewalStatus status,

    @JsonKey(name: 'current_rent') required double currentRent,
    @JsonKey(name: 'proposed_rent') required double proposedRent,
    @JsonKey(name: 'proposal_sent_at') required DateTime proposalSentAt,
    @JsonKey(name: 'proposal_notes') String? proposalNotes,
    @JsonKey(name: 'confirmation_deadline')
    required DateTime confirmationDeadline,

    @JsonKey(name: 'tenant_decision') String? tenantDecision,
    @JsonKey(name: 'tenant_decided_at') DateTime? tenantDecidedAt,

    @JsonKey(name: 'terms_accepted_at') DateTime? termsAcceptedAt,
    @JsonKey(name: 'payment_terms_accepted_at')
    DateTime? paymentTermsAcceptedAt,
    @JsonKey(name: 'rules_accepted_at') DateTime? rulesAcceptedAt,

    @JsonKey(name: 'cheque_number') String? chequeNumber,
    @JsonKey(name: 'cheque_bank_name') String? chequeBankName,
    @JsonKey(name: 'cheque_date') DateTime? chequeDate,
    @JsonKey(name: 'cheque_amount') double? chequeAmount,
    @JsonKey(name: 'cheque_copy_path') String? chequeCopyPath,
    @JsonKey(name: 'cheque_submitted_at') DateTime? chequeSubmittedAt,

    @JsonKey(name: 'created_by') String? createdBy,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,

    // Optional joined records
    @JsonKey(name: 'current_lease') Lease? currentLease,
    @JsonKey(name: 'new_lease') Lease? newLease,
  }) = _LeaseRenewal;

  factory LeaseRenewal.fromJson(Map<String, dynamic> json) =>
      _$LeaseRenewalFromJson(json);
}

extension LeaseRenewalX on LeaseRenewal {
  /// Effective status accounting for live confirmation deadline overdue check.
  LeaseRenewalStatus get effectiveStatus {
    if (status == LeaseRenewalStatus.proposalSent &&
        tenantDecision == null &&
        LeaseLifecycleHelper.isConfirmationOverdue(confirmationDeadline)) {
      return LeaseRenewalStatus.responseOverdue;
    }
    return status;
  }

  bool get isResponseOverdue =>
      effectiveStatus == LeaseRenewalStatus.responseOverdue;

  bool get awaitingTenantDecision =>
      status == LeaseRenewalStatus.proposalSent ||
      status == LeaseRenewalStatus.responseOverdue;

  List<PaymentScheduleItem> get newLeasePaymentPreview {
    final target = newLease;
    if (target == null) return const [];
    return buildPaymentSchedulePreview(
      annualRent: target.annualRent,
      securityDeposit: target.securityDeposit,
      startDate: target.startDate,
      endDate: target.endDate,
      paymentFrequency: target.paymentFrequency,
      numberOfCheques: target.numberOfCheques,
    );
  }
}
