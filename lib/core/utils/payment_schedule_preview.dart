import '../../module/admin/lease/model/payment_schedule_item.dart';
import '../enum/payment_frequency.dart';

/// Builds a preview of the payment schedule that will be generated automatically
/// in PostgreSQL (`approve_move_in_onboarding`) once the manager approves the lease.
List<PaymentScheduleItem> buildPaymentSchedulePreview({
  required double annualRent,
  required double securityDeposit,
  required DateTime startDate,
  required DateTime endDate,
  required PaymentFrequency paymentFrequency,
  required int numberOfCheques,
}) {
  if (annualRent <= 0 || numberOfCheques < 1 || endDate.isBefore(startDate)) {
    return const [];
  }

  final items = <PaymentScheduleItem>[];

  if (securityDeposit > 0) {
    items.add(
      PaymentScheduleItem(
        title: 'Security Deposit',
        dueDate: startDate,
        amount: securityDeposit,
        isSecurityDeposit: true,
      ),
    );
  }

  final intervalMonths = switch (paymentFrequency) {
    PaymentFrequency.monthly => 1,
    PaymentFrequency.quarterly => 3,
    PaymentFrequency.semiAnnual => 6,
    PaymentFrequency.annual => 12,
  };

  final regularAmount = ((annualRent / numberOfCheques) * 100).truncate() / 100;
  final lastAmount = double.parse(
    (annualRent - (regularAmount * (numberOfCheques - 1))).toStringAsFixed(2),
  );

  for (var i = 1; i <= numberOfCheques; i++) {
    final dueDate = _addMonthsClamped(startDate, (i - 1) * intervalMonths);
    final amount = i == numberOfCheques ? lastAmount : regularAmount;

    items.add(
      PaymentScheduleItem(
        title: 'Rent Installment $i of $numberOfCheques',
        dueDate: dueDate,
        amount: amount,
      ),
    );
  }

  return items;
}

DateTime _addMonthsClamped(DateTime date, int monthsToAdd) {
  final totalMonths = (date.year * 12) + (date.month - 1) + monthsToAdd;
  final targetYear = totalMonths ~/ 12;
  final targetMonth = (totalMonths % 12) + 1;
  final lastDayOfTargetMonth = DateTime(targetYear, targetMonth + 1, 0).day;
  final clampedDay = date.day > lastDayOfTargetMonth
      ? lastDayOfTargetMonth
      : date.day;
  return DateTime(targetYear, targetMonth, clampedDay);
}

/// Static MVP community rules shown during the Tenant Onboarding -> Community Rules tab.
const List<String> kDefaultCommunityRules = [
  'Quiet hours are observed daily from 10:00 PM to 7:00 AM.',
  'Move-in and move-out deliveries must be coordinated with security at the scheduled time.',
  'Vehicles must only be parked in designated resident bays with valid registration.',
  'Common areas, corridors, and balconies must be kept clean and free of obstructions.',
  'Subletting or adding unregistered long-term occupants without manager approval is prohibited.',
  'Waste must be disposed of properly in designated garbage chutes or recycling areas.',
  'Residents are responsible for ensuring visitors comply with community security guidelines.',
];
