import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_schedule_item.freezed.dart';
part 'payment_schedule_item.g.dart';

@freezed
abstract class PaymentScheduleItem with _$PaymentScheduleItem {
  const factory PaymentScheduleItem({
    required String title,
    @JsonKey(name: 'due_date') required DateTime dueDate,
    required double amount,
    @JsonKey(name: 'is_security_deposit')
    @Default(false)
    bool isSecurityDeposit,
  }) = _PaymentScheduleItem;

  factory PaymentScheduleItem.fromJson(Map<String, dynamic> json) =>
      _$PaymentScheduleItemFromJson(json);
}
