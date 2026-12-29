import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/payment_schedule_preview.dart';
import '../../../auth/core/model/profile.dart';
import '../../../auth/core/model/profile_details.dart';
import 'lease.dart';
import 'lease_co_occupant.dart';
import 'lease_movement.dart';
import 'lease_vehicle.dart';
import 'payment_schedule_item.dart';

part 'tenant_onboarding_data.freezed.dart';
part 'tenant_onboarding_data.g.dart';

@freezed
abstract class TenantOnboardingData with _$TenantOnboardingData {
  @JsonSerializable(explicitToJson: true)
  const factory TenantOnboardingData({
    required LeaseMovement movement,
    required Lease lease,
    required Profile profile,
    @JsonKey(name: 'profile_details') ProfileDetails? profileDetails,
    @JsonKey(name: 'unit_name') String? unitName,
    @JsonKey(name: 'community_name') String? communityName,
    @JsonKey(name: 'co_occupants')
    @Default([])
    List<LeaseCoOccupant> coOccupants,
    @Default([]) List<LeaseVehicle> vehicles,
  }) = _TenantOnboardingData;

  factory TenantOnboardingData.fromJson(Map<String, dynamic> json) =>
      _$TenantOnboardingDataFromJson(json);
}

extension TenantOnboardingDataX on TenantOnboardingData {
  /// Preview payment schedule shown in the Tenant Lease Review tab before lease activation.
  List<PaymentScheduleItem> get paymentSchedulePreview =>
      buildPaymentSchedulePreview(
        annualRent: lease.annualRent,
        securityDeposit: lease.securityDeposit,
        startDate: lease.startDate,
        endDate: lease.endDate,
        paymentFrequency: lease.paymentFrequency,
        numberOfCheques: lease.numberOfCheques,
      );

  bool get hasAllIdentityDocuments =>
      (profileDetails?.emiratesIdDocPath?.trim().isNotEmpty ?? false) &&
      (profileDetails?.passportDocPath?.trim().isNotEmpty ?? false) &&
      (profileDetails?.visaDocPath?.trim().isNotEmpty ?? false);
}
