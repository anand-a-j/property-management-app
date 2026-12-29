import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

enum LeaseMovementStatus {
  @JsonValue('not_started')
  notStarted,

  @JsonValue('in_progress')
  inProgress,

  @JsonValue('submitted')
  submitted,

  @JsonValue('approved')
  approved,

  @JsonValue('security_approved')
  securityApproved,

  @JsonValue('rejected')
  rejected,

  @JsonValue('completed')
  completed,

  @JsonValue('cancelled')
  cancelled,
}

extension LeaseMovementStatusExtension on LeaseMovementStatus {
  String get value {
    switch (this) {
      case LeaseMovementStatus.notStarted:
        return 'not_started';
      case LeaseMovementStatus.inProgress:
        return 'in_progress';
      case LeaseMovementStatus.submitted:
        return 'submitted';
      case LeaseMovementStatus.approved:
        return 'approved';
      case LeaseMovementStatus.securityApproved:
        return 'security_approved';
      case LeaseMovementStatus.rejected:
        return 'rejected';
      case LeaseMovementStatus.completed:
        return 'completed';
      case LeaseMovementStatus.cancelled:
        return 'cancelled';
    }
  }

  String get label {
    switch (this) {
      case LeaseMovementStatus.notStarted:
        return 'Not Started';
      case LeaseMovementStatus.inProgress:
        return 'In Progress';
      case LeaseMovementStatus.submitted:
        return 'Submitted';
      case LeaseMovementStatus.approved:
        return 'Approved';
      case LeaseMovementStatus.securityApproved:
        return 'Security Approved';
      case LeaseMovementStatus.rejected:
        return 'Changes Requested';
      case LeaseMovementStatus.completed:
        return 'Completed';
      case LeaseMovementStatus.cancelled:
        return 'Cancelled';
    }
  }

  Color get color {
    switch (this) {
      case LeaseMovementStatus.notStarted:
        return Colors.blueGrey;
      case LeaseMovementStatus.inProgress:
        return Colors.blue;
      case LeaseMovementStatus.submitted:
        return Colors.orange;
      case LeaseMovementStatus.approved:
        return Colors.teal;
      case LeaseMovementStatus.securityApproved:
        return Colors.indigo;
      case LeaseMovementStatus.rejected:
        return Colors.red;
      case LeaseMovementStatus.completed:
        return Colors.green;
      case LeaseMovementStatus.cancelled:
        return Colors.grey;
    }
  }
}
