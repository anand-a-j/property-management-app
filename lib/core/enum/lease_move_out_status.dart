import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

enum LeaseMoveOutStatus {
  @JsonValue('confirmed')
  confirmed,

  @JsonValue('inspected')
  inspected,

  @JsonValue('settled')
  settled,

  @JsonValue('completed')
  completed,

  @JsonValue('cancelled')
  cancelled,
}

extension LeaseMoveOutStatusX on LeaseMoveOutStatus {
  String get value {
    switch (this) {
      case LeaseMoveOutStatus.confirmed:
        return 'confirmed';
      case LeaseMoveOutStatus.inspected:
        return 'inspected';
      case LeaseMoveOutStatus.settled:
        return 'settled';
      case LeaseMoveOutStatus.completed:
        return 'completed';
      case LeaseMoveOutStatus.cancelled:
        return 'cancelled';
    }
  }

  String get label {
    switch (this) {
      case LeaseMoveOutStatus.confirmed:
        return 'Inspection Pending';
      case LeaseMoveOutStatus.inspected:
        return 'Settlement Pending';
      case LeaseMoveOutStatus.settled:
        return 'Ready to Close';
      case LeaseMoveOutStatus.completed:
        return 'Move-Out Completed';
      case LeaseMoveOutStatus.cancelled:
        return 'Cancelled';
    }
  }

  Color get color {
    switch (this) {
      case LeaseMoveOutStatus.confirmed:
        return Colors.orange;
      case LeaseMoveOutStatus.inspected:
        return Colors.blue;
      case LeaseMoveOutStatus.settled:
        return Colors.teal;
      case LeaseMoveOutStatus.completed:
        return Colors.green;
      case LeaseMoveOutStatus.cancelled:
        return Colors.grey;
    }
  }
}

enum DepositRefundStatus {
  @JsonValue('pending')
  pending,

  @JsonValue('approved')
  approved,

  @JsonValue('processed')
  processed,
}

extension DepositRefundStatusX on DepositRefundStatus {
  String get value {
    switch (this) {
      case DepositRefundStatus.pending:
        return 'pending';
      case DepositRefundStatus.approved:
        return 'approved';
      case DepositRefundStatus.processed:
        return 'processed';
    }
  }

  String get label {
    switch (this) {
      case DepositRefundStatus.pending:
        return 'Pending Approval';
      case DepositRefundStatus.approved:
        return 'Approved';
      case DepositRefundStatus.processed:
        return 'Refund Processed';
    }
  }
}
