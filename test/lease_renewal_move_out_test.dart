import 'package:flutter_test/flutter_test.dart';
import 'package:naseem/core/enum/lease_move_out_status.dart';
import 'package:naseem/core/enum/lease_movement_status.dart';
import 'package:naseem/core/enum/lease_movement_type.dart';
import 'package:naseem/core/enum/lease_renewal_status.dart';
import 'package:naseem/core/enum/lease_status.dart';
import 'package:naseem/core/enum/payment_frequency.dart';
import 'package:naseem/core/enum/resident_status.dart';
import 'package:naseem/core/enum/user_role.dart';
import 'package:naseem/core/extension/lease_movement_extension.dart';
import 'package:naseem/core/utils/lease_lifecycle_helper.dart';
import 'package:naseem/core/utils/payment_schedule_preview.dart';
import 'package:naseem/module/admin/lease/model/lease.dart';
import 'package:naseem/module/admin/lease/model/lease_co_occupant.dart';
import 'package:naseem/module/admin/lease/model/lease_move_out.dart';
import 'package:naseem/module/admin/lease/model/lease_movement.dart';
import 'package:naseem/module/admin/lease/model/lease_renewal.dart';
import 'package:naseem/module/admin/resident/model/resident_list_response.dart';
import 'package:naseem/module/auth/core/model/profile.dart';
import 'package:naseem/module/resident/home/model/resident_lease_details.dart';

void main() {
  group('LeaseLifecycleHelper', () {
    test('calculates remaining days and 130-day renewal window accurately', () {
      final ref = DateTime(2026, 8, 22);
      final endWithin130 = DateTime(2026, 12, 30); // 130 days away
      final endOutside130 = DateTime(2026, 12, 31); // 131 days away

      expect(
        LeaseLifecycleHelper.daysUntilExpiry(endWithin130, referenceDate: ref),
        130,
      );
      expect(
        LeaseLifecycleHelper.isWithinRenewalWindow(
          endWithin130,
          referenceDate: ref,
        ),
        isTrue,
      );
      expect(
        LeaseLifecycleHelper.isWithinRenewalWindow(
          endOutside130,
          referenceDate: ref,
        ),
        isFalse,
      );
    });

    test('calculates 60-day confirmation deadline and overdue state', () {
      final expiry = DateTime(2026, 12, 30);
      final deadline = LeaseLifecycleHelper.confirmationDeadline(expiry);
      expect(deadline, DateTime(2026, 10, 31));

      expect(
        LeaseLifecycleHelper.isConfirmationOverdue(
          deadline,
          referenceDate: DateTime(2026, 10, 31),
        ),
        isFalse,
      );
      expect(
        LeaseLifecycleHelper.isConfirmationOverdue(
          deadline,
          referenceDate: DateTime(2026, 11, 1),
        ),
        isTrue,
      );
    });

    test('suggests consecutive renewal start date without overlapping', () {
      final existingEnd = DateTime(2026, 12, 30);
      final newStart = LeaseLifecycleHelper.suggestedRenewalStartDate(
        existingEnd,
      );
      expect(newStart, DateTime(2026, 12, 31));
      expect(newStart.isAfter(existingEnd), isTrue);

      final newEnd = LeaseLifecycleHelper.suggestedRenewalEndDate(
        DateTime(2027, 1, 1),
      );
      expect(newEnd, DateTime(2027, 12, 31));
    });

    test('computes refundable security deposit accurately', () {
      expect(
        LeaseLifecycleHelper.calculateRefundableDeposit(
          securityDeposit: 5000,
          approvedDeductions: 750.50,
          outstandingDues: 249.50,
        ),
        4000.0,
      );

      // Handles balance owed by tenant when deductions + dues exceed deposit
      expect(
        LeaseLifecycleHelper.calculateRefundableDeposit(
          securityDeposit: 2000,
          approvedDeductions: 1500,
          outstandingDues: 1000,
        ),
        -500.0,
      );
    });

    test('formats expiry warning text for future, today, and expired', () {
      final ref = DateTime(2026, 12, 10);
      expect(
        LeaseLifecycleHelper.expiryWarningText(
          DateTime(2026, 12, 30),
          referenceDate: ref,
        ),
        'Expires in 20 days',
      );
      expect(
        LeaseLifecycleHelper.expiryWarningText(
          DateTime(2026, 12, 10),
          referenceDate: ref,
        ),
        'Expires today',
      );
      expect(
        LeaseLifecycleHelper.expiryWarningText(
          DateTime(2026, 12, 8),
          referenceDate: ref,
        ),
        'Expired 2 days ago',
      );
    });
  });

  group('Payment Schedule Preview for Renewals', () {
    test('sums installments cleanly to exact annual rent with rounding', () {
      final items = buildPaymentSchedulePreview(
        annualRent: 100000,
        securityDeposit: 5000,
        startDate: DateTime(2027, 1, 1),
        endDate: DateTime(2027, 12, 31),
        paymentFrequency: PaymentFrequency.quarterly,
        numberOfCheques: 3,
      );

      expect(items.length, 4); // 1 deposit + 3 cheques
      expect(items.first.isSecurityDeposit, isTrue);
      expect(items.first.amount, 5000);

      final rentSum = items
          .where((i) => !i.isSecurityDeposit)
          .fold<double>(0, (sum, item) => sum + item.amount);
      expect(double.parse(rentSum.toStringAsFixed(2)), 100000.0);
    });
  });

  group('LeaseRenewal & LeaseMoveOut business rules', () {
    test('LeaseRenewal detects overdue deadline without auto-confirming', () {
      final now = DateTime.now();
      final renewal = LeaseRenewal(
        id: 'ren-1',
        orgId: 'org-1',
        currentLeaseId: 'lease-1',
        unitId: 'unit-1',
        residentId: 'res-1',
        status: LeaseRenewalStatus.proposalSent,
        currentRent: 60000,
        proposedRent: 65000,
        proposalSentAt: now.subtract(const Duration(days: 40)),
        confirmationDeadline: now.subtract(const Duration(days: 2)),
        createdAt: now,
        updatedAt: now,
      );

      expect(renewal.tenantDecision, isNull);
      expect(renewal.effectiveStatus, LeaseRenewalStatus.responseOverdue);
      expect(renewal.isResponseOverdue, isTrue);
    });

    test('LeaseMoveOut blocks lease closure until inspection is completed and tracks separate deposit return', () {
      final now = DateTime.now();
      final initial = LeaseMoveOut(
        id: 'mo-1',
        orgId: 'org-1',
        leaseId: 'lease-1',
        unitId: 'unit-1',
        residentId: 'res-1',
        status: LeaseMoveOutStatus.confirmed,
        decisionRecordedAt: now,
        securityDepositAmount: 5000,
        deductionsAmount: 500,
        outstandingDuesAmount: 0,
        refundableAmount: 4500,
        refundStatus: DepositRefundStatus.pending,
        createdAt: now,
        updatedAt: now,
      );

      expect(initial.canCloseLease, isFalse);
      expect(initial.hasPendingDepositReturn, isTrue);

      final inspected = initial.copyWith(
        status: LeaseMoveOutStatus.inspected,
        damageFound: true,
        damageDescription: 'Minor wall scuffs',
        allKeysAndAccessItemsReturned: true,
        inspectionCompletedAt: now,
      );
      expect(inspected.canCloseLease, isTrue);
      expect(inspected.damageFound, isTrue);
      expect(inspected.allKeysAndAccessItemsReturned, isTrue);
      expect(inspected.computedRefundable, 4500.0);

      final processed = inspected.copyWith(
        refundStatus: DepositRefundStatus.processed,
        refundProcessedAt: now,
      );
      expect(processed.hasPendingDepositReturn, isFalse);
    });

    test('LeaseCoOccupant supports static relationship options without phone', () {
      expect(
        LeaseCoOccupant.relationshipOptions,
        ['Spouse', 'Child', 'Parent', 'Sibling', 'Friend', 'Relative', 'Other'],
      );

      const occupant = LeaseCoOccupant(name: 'Sara', relationship: 'Spouse');
      expect(occupant.name, 'Sara');
      expect(occupant.relationship, 'Spouse');
      expect(occupant.phone, isNull);
    });

    test('Move-in requires final manager approval after security approval to complete', () {
      final now = DateTime.now();
      final readyForSecurity = LeaseMovement(
        id: 'mv-1',
        leaseId: 'lease-1',
        movementType: LeaseMovementType.moveIn,
        status: LeaseMovementStatus.approved,
        requestedBy: 'res-1',
        requestedAt: now,
        moveInDetailsSubmittedAt: now,
        createdAt: now,
        updatedAt: now,
      );

      expect(readyForSecurity.isReadyForSecurity, isTrue);
      expect(readyForSecurity.isAwaitingFinalManagerApproval, isFalse);
      expect(readyForSecurity.isCompleted, isFalse);

      final securityApproved = readyForSecurity.copyWith(
        status: LeaseMovementStatus.securityApproved,
        securityReviewedAt: now,
      );

      expect(securityApproved.isReadyForSecurity, isFalse);
      expect(securityApproved.isAwaitingFinalManagerApproval, isTrue);
      expect(securityApproved.isCompleted, isFalse);

      final completed = securityApproved.copyWith(
        status: LeaseMovementStatus.completed,
        moveInFinalApprovedAt: now,
        completedAt: now,
      );

      expect(completed.isAwaitingFinalManagerApproval, isFalse);
      expect(completed.isCompleted, isTrue);
    });

    test('Lease renewal preserves previousLeaseId and scheduled status', () {
      final now = DateTime.now();
      final newLease = Lease(
        id: 'lease-2',
        leaseNumber: 'LSE-2027-001',
        unitId: 'unit-1',
        residentId: 'res-1',
        previousLeaseId: 'lease-1',
        startDate: DateTime(2027, 1, 1),
        endDate: DateTime(2027, 12, 31),
        annualRent: 65000,
        paymentFrequency: PaymentFrequency.quarterly,
        numberOfCheques: 4,
        status: LeaseStatus.scheduled,
        createdAt: now,
        updatedAt: now,
      );

      expect(newLease.isRenewalLease, isTrue);
      expect(newLease.isScheduled, isTrue);
    });

    test('ResidentListResponse & ResidentLeaseDetails expose warning flags', () {
      final now = DateTime.now();
      final endSoon = now.add(const Duration(days: 80));

      final listItem = ResidentListResponse(
        residentName: 'Jane Doe',
        profile: const Profile(
          id: 'res-1',
          name: 'Jane Doe',
          email: 'jane@example.com',
          role: UserRole.resident,
        ),
        residentStatus: ResidentStatus.current,
        currentLeaseId: 'lease-1',
        currentLeaseEndDate: endSoon,
        daysToExpiry: 80,
        activeRenewalId: 'ren-1',
        activeRenewalStatus: LeaseRenewalStatus.proposalSent,
      );

      expect(listItem.hasExpiryWarning, isTrue);
      expect(listItem.isUnderRenewal, isTrue);

      final residentLease = ResidentLeaseDetails(
        leaseId: 'lease-1',
        leaseNumber: 'LSE-001',
        residentId: 'res-1',
        leaseStatus: LeaseStatus.active,
        startDate: now.subtract(const Duration(days: 285)),
        endDate: endSoon,
        annualRent: 60000,
        securityDeposit: 5000,
        paymentFrequency: 'quarterly',
        numberOfCheques: 4,
        unitId: 'unit-1',
        unitName: 'Apt 101',
        communityId: 'comm-1',
        communityName: 'Palm Residence',
        activeRenewalId: 'ren-1',
        activeRenewalStatus: LeaseRenewalStatus.termsShared,
      );

      expect(residentLease.hasRenewalTermsToAccept, isTrue);
      expect(residentLease.hasPendingRenewalDecision, isFalse);
    });
  });
}
