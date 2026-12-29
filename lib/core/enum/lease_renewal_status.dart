import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

enum LeaseRenewalStatus {
  @JsonValue('proposal_sent')
  proposalSent,

  @JsonValue('response_overdue')
  responseOverdue,

  @JsonValue('confirmed')
  confirmed,

  @JsonValue('terms_shared')
  termsShared,

  @JsonValue('tenant_accepted')
  tenantAccepted,

  @JsonValue('completed')
  completed,

  @JsonValue('moved_out')
  movedOut,

  @JsonValue('cancelled')
  cancelled,
}

extension LeaseRenewalStatusX on LeaseRenewalStatus {
  String get value {
    switch (this) {
      case LeaseRenewalStatus.proposalSent:
        return 'proposal_sent';
      case LeaseRenewalStatus.responseOverdue:
        return 'response_overdue';
      case LeaseRenewalStatus.confirmed:
        return 'confirmed';
      case LeaseRenewalStatus.termsShared:
        return 'terms_shared';
      case LeaseRenewalStatus.tenantAccepted:
        return 'tenant_accepted';
      case LeaseRenewalStatus.completed:
        return 'completed';
      case LeaseRenewalStatus.movedOut:
        return 'moved_out';
      case LeaseRenewalStatus.cancelled:
        return 'cancelled';
    }
  }

  String get label {
    switch (this) {
      case LeaseRenewalStatus.proposalSent:
        return 'Proposal Sent';
      case LeaseRenewalStatus.responseOverdue:
        return 'Response Overdue';
      case LeaseRenewalStatus.confirmed:
        return 'Under Renewal';
      case LeaseRenewalStatus.termsShared:
        return 'Terms Shared';
      case LeaseRenewalStatus.tenantAccepted:
        return 'Tenant Accepted';
      case LeaseRenewalStatus.completed:
        return 'Renewal Completed';
      case LeaseRenewalStatus.movedOut:
        return 'Moving Out';
      case LeaseRenewalStatus.cancelled:
        return 'Cancelled';
    }
  }

  Color get color {
    switch (this) {
      case LeaseRenewalStatus.proposalSent:
        return Colors.blue;
      case LeaseRenewalStatus.responseOverdue:
        return Colors.red;
      case LeaseRenewalStatus.confirmed:
        return Colors.indigo;
      case LeaseRenewalStatus.termsShared:
        return Colors.orange;
      case LeaseRenewalStatus.tenantAccepted:
        return Colors.teal;
      case LeaseRenewalStatus.completed:
        return Colors.green;
      case LeaseRenewalStatus.movedOut:
        return Colors.deepOrange;
      case LeaseRenewalStatus.cancelled:
        return Colors.grey;
    }
  }

  bool get isInProgress =>
      this == LeaseRenewalStatus.proposalSent ||
      this == LeaseRenewalStatus.responseOverdue ||
      this == LeaseRenewalStatus.confirmed ||
      this == LeaseRenewalStatus.termsShared ||
      this == LeaseRenewalStatus.tenantAccepted;
}
