// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tenant_onboarding_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TenantOnboardingData _$TenantOnboardingDataFromJson(
  Map<String, dynamic> json,
) => _TenantOnboardingData(
  movement: LeaseMovement.fromJson(json['movement'] as Map<String, dynamic>),
  lease: Lease.fromJson(json['lease'] as Map<String, dynamic>),
  profile: Profile.fromJson(json['profile'] as Map<String, dynamic>),
  profileDetails: json['profile_details'] == null
      ? null
      : ProfileDetails.fromJson(
          json['profile_details'] as Map<String, dynamic>,
        ),
  unitName: json['unit_name'] as String?,
  communityName: json['community_name'] as String?,
  coOccupants:
      (json['co_occupants'] as List<dynamic>?)
          ?.map((e) => LeaseCoOccupant.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  vehicles:
      (json['vehicles'] as List<dynamic>?)
          ?.map((e) => LeaseVehicle.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$TenantOnboardingDataToJson(
  _TenantOnboardingData instance,
) => <String, dynamic>{
  'movement': instance.movement.toJson(),
  'lease': instance.lease.toJson(),
  'profile': instance.profile.toJson(),
  'profile_details': instance.profileDetails?.toJson(),
  'unit_name': instance.unitName,
  'community_name': instance.communityName,
  'co_occupants': instance.coOccupants.map((e) => e.toJson()).toList(),
  'vehicles': instance.vehicles.map((e) => e.toJson()).toList(),
};
