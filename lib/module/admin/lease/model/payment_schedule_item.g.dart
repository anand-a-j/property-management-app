// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_schedule_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentScheduleItem _$PaymentScheduleItemFromJson(Map<String, dynamic> json) =>
    _PaymentScheduleItem(
      title: json['title'] as String,
      dueDate: DateTime.parse(json['due_date'] as String),
      amount: (json['amount'] as num).toDouble(),
      isSecurityDeposit: json['is_security_deposit'] as bool? ?? false,
    );

Map<String, dynamic> _$PaymentScheduleItemToJson(
  _PaymentScheduleItem instance,
) => <String, dynamic>{
  'title': instance.title,
  'due_date': instance.dueDate.toIso8601String(),
  'amount': instance.amount,
  'is_security_deposit': instance.isSecurityDeposit,
};
