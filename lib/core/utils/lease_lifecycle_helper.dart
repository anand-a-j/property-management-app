/// Pure date & financial calculations for Lease Renewal and Move-Out workflows.
/// Keeps business rules centralized, consistent, and easily unit-testable.
class LeaseLifecycleHelper {
  LeaseLifecycleHelper._();

  static const int renewalInitiationDays = 130;
  static const int renewalProposalDays = 90;
  static const int tenantConfirmationDays = 60;

  /// Calendar days remaining until [endDate] from [referenceDate] (default: today).
  /// Negative when already expired.
  static int daysUntilExpiry(DateTime endDate, {DateTime? referenceDate}) {
    final now = referenceDate ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final expiry = DateTime(endDate.year, endDate.month, endDate.day);
    return expiry.difference(today).inDays;
  }

  /// True when an active lease is within the 130-day expiry warning window.
  static bool isWithinRenewalWindow(
    DateTime endDate, {
    DateTime? referenceDate,
  }) {
    final remaining = daysUntilExpiry(endDate, referenceDate: referenceDate);
    return remaining <= renewalInitiationDays;
  }

  /// 60-day tenant confirmation deadline derived from lease [endDate].
  static DateTime confirmationDeadline(DateTime endDate) {
    final expiry = DateTime(endDate.year, endDate.month, endDate.day);
    return expiry.subtract(const Duration(days: tenantConfirmationDays));
  }

  /// True when [referenceDate] is strictly past [deadline] without a tenant decision.
  static bool isConfirmationOverdue(
    DateTime deadline, {
    DateTime? referenceDate,
  }) {
    final now = referenceDate ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final limit = DateTime(deadline.year, deadline.month, deadline.day);
    return today.isAfter(limit);
  }

  /// Suggested start date for a renewed lease: the day after [currentEndDate].
  static DateTime suggestedRenewalStartDate(DateTime currentEndDate) {
    final expiry = DateTime(
      currentEndDate.year,
      currentEndDate.month,
      currentEndDate.day,
    );
    return expiry.add(const Duration(days: 1));
  }

  /// Suggested end date for a 1-year renewed lease starting on [newStartDate].
  static DateTime suggestedRenewalEndDate(DateTime newStartDate) {
    return DateTime(
      newStartDate.year + 1,
      newStartDate.month,
      newStartDate.day,
    ).subtract(const Duration(days: 1));
  }

  /// Security deposit settlement formula:
  /// Refundable Amount = Security Deposit - Approved Deductions - Outstanding Dues
  static double calculateRefundableDeposit({
    required double securityDeposit,
    required double approvedDeductions,
    required double outstandingDues,
  }) {
    final raw = securityDeposit - approvedDeductions - outstandingDues;
    return double.parse(raw.toStringAsFixed(2));
  }

  /// Human-readable expiry badge text for Resident Cards and Unit Details.
  static String expiryWarningText(DateTime endDate, {DateTime? referenceDate}) {
    final days = daysUntilExpiry(endDate, referenceDate: referenceDate);
    if (days < 0) {
      return 'Expired ${days.abs()} day${days.abs() == 1 ? '' : 's'} ago';
    }
    if (days == 0) {
      return 'Expires today';
    }
    return 'Expires in $days day${days == 1 ? '' : 's'}';
  }
}
