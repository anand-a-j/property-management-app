import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

enum LeaseStatus {
  @JsonValue('draft')
  draft,

  @JsonValue('awaiting_move_in')
  awaitingMoveIn,

  @JsonValue('scheduled')
  scheduled,

  @JsonValue('active')
  active,

  @JsonValue('ending_soon')
  endingSoon,

  @JsonValue('expired')
  expired,

  @JsonValue('terminated')
  terminated,

  @JsonValue('cancelled')
  cancelled,
}

extension LeaseStatusExtension on LeaseStatus {
  String get value {
    switch (this) {
      case LeaseStatus.draft:
        return 'draft';
      case LeaseStatus.awaitingMoveIn:
        return 'awaiting_move_in';
      case LeaseStatus.scheduled:
        return 'scheduled';
      case LeaseStatus.active:
        return 'active';
      case LeaseStatus.endingSoon:
        return 'ending_soon';
      case LeaseStatus.expired:
        return 'expired';
      case LeaseStatus.terminated:
        return 'terminated';
      case LeaseStatus.cancelled:
        return 'cancelled';
    }
  }

  String get label {
    switch (this) {
      case LeaseStatus.draft:
        return 'Draft';
      case LeaseStatus.awaitingMoveIn:
        return 'Awaiting Move-in';
      case LeaseStatus.scheduled:
        return 'Scheduled Renewal';
      case LeaseStatus.active:
        return 'Active';
      case LeaseStatus.endingSoon:
        return 'Ending Soon';
      case LeaseStatus.expired:
        return 'Expired';
      case LeaseStatus.terminated:
        return 'Terminated';
      case LeaseStatus.cancelled:
        return 'Cancelled';
    }
  }

  Color get color {
    switch (this) {
      case LeaseStatus.draft:
        return Colors.blueGrey;
      case LeaseStatus.awaitingMoveIn:
        return Colors.blue;
      case LeaseStatus.scheduled:
        return Colors.indigo;
      case LeaseStatus.active:
        return Colors.green;
      case LeaseStatus.endingSoon:
        return Colors.amber;
      case LeaseStatus.expired:
        return Colors.orange;
      case LeaseStatus.terminated:
        return Colors.red;
      case LeaseStatus.cancelled:
        return Colors.grey;
    }
  }

  /// Derives display status (e.g. `endingSoon` when an active lease ends within 130 days).
  LeaseStatus effectiveForEndDate(
    DateTime endDate, {
    int endingSoonDays = 130,
  }) {
    if (this != LeaseStatus.active) return this;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final end = DateTime(endDate.year, endDate.month, endDate.day);

    if (end.isBefore(today)) {
      return LeaseStatus.expired;
    }

    if (end.difference(today).inDays <= endingSoonDays) {
      return LeaseStatus.endingSoon;
    }

    return LeaseStatus.active;
  }
}
