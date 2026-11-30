import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enum/payment_status.dart';
import '../../../../core/enum/payment_type.dart';
import 'lease_payment_details.dart';

part 'payment.freezed.dart';
part 'payment.g.dart';

@freezed
abstract class Payment with _$Payment {
  const factory Payment({
    required String id,

    @JsonKey(name: 'payment_number') required String paymentNumber,

    @JsonKey(name: 'lease_id') required String leaseId,

    @JsonKey(name: 'due_date') required DateTime dueDate,

    required double amount,

    @JsonKey(name: 'payment_type') required PaymentType paymentType,

    @Default(PaymentStatus.draft) PaymentStatus status,

    @JsonKey(name: 'paid_date') required DateTime? paidDate,

    @JsonKey(name: 'cheque_number') required String? chequeNumber,

    @JsonKey(name: 'cheque_copy_path') required String? chequeCopyPath,

    @JsonKey(name: 'cheque_submitted_at') required DateTime? chequeSubmittedAt,

    @JsonKey(name: 'bounce_reason') required String? bounceReason,

    @JsonKey(name: 'bank_name') String? bankName,

    @JsonKey(name: 'cheque_amount') double? chequeAmount,

    @JsonKey(name: 'cheque_date') DateTime? chequeDate,

    required String? description,

    @JsonKey(name: 'created_at') required DateTime createdAt,

    @JsonKey(name: 'updated_at') required DateTime updatedAt,

    @JsonKey(name: 'deleted_at') required DateTime? deletedAt,

    required LeasePaymentDetails? lease,
  }) = _Payment;

  factory Payment.fromJson(Map<String, dynamic> json) =>
      _$PaymentFromJson(json);
}
