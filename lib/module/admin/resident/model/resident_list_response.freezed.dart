// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resident_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ResidentListResponse {

@JsonKey(name: 'resident_name') String get residentName; Profile get profile;@JsonKey(name: 'profile_details') ProfileDetails? get profileDetails;@JsonKey(name: 'resident_status') ResidentStatus get residentStatus;@JsonKey(name: 'latest_lease_id') String? get latestLeaseId;@JsonKey(name: 'latest_lease_status') LeaseStatus? get latestLeaseStatus;@JsonKey(name: 'latest_move_in_id') String? get latestMoveInId;@JsonKey(name: 'latest_move_in_status') LeaseMovementStatus? get latestMoveInStatus;@JsonKey(name: 'current_lease_id') String? get currentLeaseId;@JsonKey(name: 'current_lease_end_date') DateTime? get currentLeaseEndDate;@JsonKey(name: 'days_to_expiry') int? get daysToExpiry;@JsonKey(name: 'current_unit_id') String? get currentUnitId;@JsonKey(name: 'current_unit_name') String? get currentUnitName;@JsonKey(name: 'community_id') String? get communityId;@JsonKey(name: 'community_name') String? get communityName;@JsonKey(name: 'active_renewal_id') String? get activeRenewalId;@JsonKey(name: 'active_renewal_status') LeaseRenewalStatus? get activeRenewalStatus;@JsonKey(name: 'active_move_out_id') String? get activeMoveOutId;@JsonKey(name: 'active_move_out_status') LeaseMoveOutStatus? get activeMoveOutStatus;
/// Create a copy of ResidentListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResidentListResponseCopyWith<ResidentListResponse> get copyWith => _$ResidentListResponseCopyWithImpl<ResidentListResponse>(this as ResidentListResponse, _$identity);

  /// Serializes this ResidentListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ResidentListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResidentListResponse&&(identical(other.residentName, _this.residentName) || other.residentName == _this.residentName)&&(identical(other.profile, _this.profile) || other.profile == _this.profile)&&(identical(other.profileDetails, _this.profileDetails) || other.profileDetails == _this.profileDetails)&&(identical(other.residentStatus, _this.residentStatus) || other.residentStatus == _this.residentStatus)&&(identical(other.latestLeaseId, _this.latestLeaseId) || other.latestLeaseId == _this.latestLeaseId)&&(identical(other.latestLeaseStatus, _this.latestLeaseStatus) || other.latestLeaseStatus == _this.latestLeaseStatus)&&(identical(other.latestMoveInId, _this.latestMoveInId) || other.latestMoveInId == _this.latestMoveInId)&&(identical(other.latestMoveInStatus, _this.latestMoveInStatus) || other.latestMoveInStatus == _this.latestMoveInStatus)&&(identical(other.currentLeaseId, _this.currentLeaseId) || other.currentLeaseId == _this.currentLeaseId)&&(identical(other.currentLeaseEndDate, _this.currentLeaseEndDate) || other.currentLeaseEndDate == _this.currentLeaseEndDate)&&(identical(other.daysToExpiry, _this.daysToExpiry) || other.daysToExpiry == _this.daysToExpiry)&&(identical(other.currentUnitId, _this.currentUnitId) || other.currentUnitId == _this.currentUnitId)&&(identical(other.currentUnitName, _this.currentUnitName) || other.currentUnitName == _this.currentUnitName)&&(identical(other.communityId, _this.communityId) || other.communityId == _this.communityId)&&(identical(other.communityName, _this.communityName) || other.communityName == _this.communityName)&&(identical(other.activeRenewalId, _this.activeRenewalId) || other.activeRenewalId == _this.activeRenewalId)&&(identical(other.activeRenewalStatus, _this.activeRenewalStatus) || other.activeRenewalStatus == _this.activeRenewalStatus)&&(identical(other.activeMoveOutId, _this.activeMoveOutId) || other.activeMoveOutId == _this.activeMoveOutId)&&(identical(other.activeMoveOutStatus, _this.activeMoveOutStatus) || other.activeMoveOutStatus == _this.activeMoveOutStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ResidentListResponse;
  return Object.hashAll([runtimeType,_this.residentName,_this.profile,_this.profileDetails,_this.residentStatus,_this.latestLeaseId,_this.latestLeaseStatus,_this.latestMoveInId,_this.latestMoveInStatus,_this.currentLeaseId,_this.currentLeaseEndDate,_this.daysToExpiry,_this.currentUnitId,_this.currentUnitName,_this.communityId,_this.communityName,_this.activeRenewalId,_this.activeRenewalStatus,_this.activeMoveOutId,_this.activeMoveOutStatus]);
}

@override
String toString() {
  final _this = this as ResidentListResponse;
  return 'ResidentListResponse(residentName: ${_this.residentName}, profile: ${_this.profile}, profileDetails: ${_this.profileDetails}, residentStatus: ${_this.residentStatus}, latestLeaseId: ${_this.latestLeaseId}, latestLeaseStatus: ${_this.latestLeaseStatus}, latestMoveInId: ${_this.latestMoveInId}, latestMoveInStatus: ${_this.latestMoveInStatus}, currentLeaseId: ${_this.currentLeaseId}, currentLeaseEndDate: ${_this.currentLeaseEndDate}, daysToExpiry: ${_this.daysToExpiry}, currentUnitId: ${_this.currentUnitId}, currentUnitName: ${_this.currentUnitName}, communityId: ${_this.communityId}, communityName: ${_this.communityName}, activeRenewalId: ${_this.activeRenewalId}, activeRenewalStatus: ${_this.activeRenewalStatus}, activeMoveOutId: ${_this.activeMoveOutId}, activeMoveOutStatus: ${_this.activeMoveOutStatus})';
}


}

/// @nodoc
abstract mixin class $ResidentListResponseCopyWith<$Res>  {
  factory $ResidentListResponseCopyWith(ResidentListResponse value, $Res Function(ResidentListResponse) _then) = _$ResidentListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'resident_name') String residentName, Profile profile,@JsonKey(name: 'profile_details') ProfileDetails? profileDetails,@JsonKey(name: 'resident_status') ResidentStatus residentStatus,@JsonKey(name: 'latest_lease_id') String? latestLeaseId,@JsonKey(name: 'latest_lease_status') LeaseStatus? latestLeaseStatus,@JsonKey(name: 'latest_move_in_id') String? latestMoveInId,@JsonKey(name: 'latest_move_in_status') LeaseMovementStatus? latestMoveInStatus,@JsonKey(name: 'current_lease_id') String? currentLeaseId,@JsonKey(name: 'current_lease_end_date') DateTime? currentLeaseEndDate,@JsonKey(name: 'days_to_expiry') int? daysToExpiry,@JsonKey(name: 'current_unit_id') String? currentUnitId,@JsonKey(name: 'current_unit_name') String? currentUnitName,@JsonKey(name: 'community_id') String? communityId,@JsonKey(name: 'community_name') String? communityName,@JsonKey(name: 'active_renewal_id') String? activeRenewalId,@JsonKey(name: 'active_renewal_status') LeaseRenewalStatus? activeRenewalStatus,@JsonKey(name: 'active_move_out_id') String? activeMoveOutId,@JsonKey(name: 'active_move_out_status') LeaseMoveOutStatus? activeMoveOutStatus
});


$ProfileCopyWith<$Res> get profile;$ProfileDetailsCopyWith<$Res>? get profileDetails;

}
/// @nodoc
class _$ResidentListResponseCopyWithImpl<$Res>
    implements $ResidentListResponseCopyWith<$Res> {
  _$ResidentListResponseCopyWithImpl(this._self, this._then);

  final ResidentListResponse _self;
  final $Res Function(ResidentListResponse) _then;

/// Create a copy of ResidentListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? residentName = null,Object? profile = null,Object? profileDetails = freezed,Object? residentStatus = null,Object? latestLeaseId = freezed,Object? latestLeaseStatus = freezed,Object? latestMoveInId = freezed,Object? latestMoveInStatus = freezed,Object? currentLeaseId = freezed,Object? currentLeaseEndDate = freezed,Object? daysToExpiry = freezed,Object? currentUnitId = freezed,Object? currentUnitName = freezed,Object? communityId = freezed,Object? communityName = freezed,Object? activeRenewalId = freezed,Object? activeRenewalStatus = freezed,Object? activeMoveOutId = freezed,Object? activeMoveOutStatus = freezed,}) {
  return _then(ResidentListResponse(
residentName: null == residentName ? _self.residentName : residentName // ignore: cast_nullable_to_non_nullable
as String,profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile,profileDetails: freezed == profileDetails ? _self.profileDetails : profileDetails // ignore: cast_nullable_to_non_nullable
as ProfileDetails?,residentStatus: null == residentStatus ? _self.residentStatus : residentStatus // ignore: cast_nullable_to_non_nullable
as ResidentStatus,latestLeaseId: freezed == latestLeaseId ? _self.latestLeaseId : latestLeaseId // ignore: cast_nullable_to_non_nullable
as String?,latestLeaseStatus: freezed == latestLeaseStatus ? _self.latestLeaseStatus : latestLeaseStatus // ignore: cast_nullable_to_non_nullable
as LeaseStatus?,latestMoveInId: freezed == latestMoveInId ? _self.latestMoveInId : latestMoveInId // ignore: cast_nullable_to_non_nullable
as String?,latestMoveInStatus: freezed == latestMoveInStatus ? _self.latestMoveInStatus : latestMoveInStatus // ignore: cast_nullable_to_non_nullable
as LeaseMovementStatus?,currentLeaseId: freezed == currentLeaseId ? _self.currentLeaseId : currentLeaseId // ignore: cast_nullable_to_non_nullable
as String?,currentLeaseEndDate: freezed == currentLeaseEndDate ? _self.currentLeaseEndDate : currentLeaseEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,daysToExpiry: freezed == daysToExpiry ? _self.daysToExpiry : daysToExpiry // ignore: cast_nullable_to_non_nullable
as int?,currentUnitId: freezed == currentUnitId ? _self.currentUnitId : currentUnitId // ignore: cast_nullable_to_non_nullable
as String?,currentUnitName: freezed == currentUnitName ? _self.currentUnitName : currentUnitName // ignore: cast_nullable_to_non_nullable
as String?,communityId: freezed == communityId ? _self.communityId : communityId // ignore: cast_nullable_to_non_nullable
as String?,communityName: freezed == communityName ? _self.communityName : communityName // ignore: cast_nullable_to_non_nullable
as String?,activeRenewalId: freezed == activeRenewalId ? _self.activeRenewalId : activeRenewalId // ignore: cast_nullable_to_non_nullable
as String?,activeRenewalStatus: freezed == activeRenewalStatus ? _self.activeRenewalStatus : activeRenewalStatus // ignore: cast_nullable_to_non_nullable
as LeaseRenewalStatus?,activeMoveOutId: freezed == activeMoveOutId ? _self.activeMoveOutId : activeMoveOutId // ignore: cast_nullable_to_non_nullable
as String?,activeMoveOutStatus: freezed == activeMoveOutStatus ? _self.activeMoveOutStatus : activeMoveOutStatus // ignore: cast_nullable_to_non_nullable
as LeaseMoveOutStatus?,
  ));
}
/// Create a copy of ResidentListResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res> get profile {
  
  return $ProfileCopyWith<$Res>(_self.profile, (value) {
    return _then(_self.copyWith(profile: value));
  });
}/// Create a copy of ResidentListResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileDetailsCopyWith<$Res>? get profileDetails {
    if (_self.profileDetails == null) {
    return null;
  }

  return $ProfileDetailsCopyWith<$Res>(_self.profileDetails!, (value) {
    return _then(_self.copyWith(profileDetails: value));
  });
}
}


/// Adds pattern-matching-related methods to [ResidentListResponse].
extension ResidentListResponsePatterns on ResidentListResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResidentListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResidentListResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResidentListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ResidentListResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResidentListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ResidentListResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'resident_name')  String residentName,  Profile profile, @JsonKey(name: 'profile_details')  ProfileDetails? profileDetails, @JsonKey(name: 'resident_status')  ResidentStatus residentStatus, @JsonKey(name: 'latest_lease_id')  String? latestLeaseId, @JsonKey(name: 'latest_lease_status')  LeaseStatus? latestLeaseStatus, @JsonKey(name: 'latest_move_in_id')  String? latestMoveInId, @JsonKey(name: 'latest_move_in_status')  LeaseMovementStatus? latestMoveInStatus, @JsonKey(name: 'current_lease_id')  String? currentLeaseId, @JsonKey(name: 'current_lease_end_date')  DateTime? currentLeaseEndDate, @JsonKey(name: 'days_to_expiry')  int? daysToExpiry, @JsonKey(name: 'current_unit_id')  String? currentUnitId, @JsonKey(name: 'current_unit_name')  String? currentUnitName, @JsonKey(name: 'community_id')  String? communityId, @JsonKey(name: 'community_name')  String? communityName, @JsonKey(name: 'active_renewal_id')  String? activeRenewalId, @JsonKey(name: 'active_renewal_status')  LeaseRenewalStatus? activeRenewalStatus, @JsonKey(name: 'active_move_out_id')  String? activeMoveOutId, @JsonKey(name: 'active_move_out_status')  LeaseMoveOutStatus? activeMoveOutStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResidentListResponse() when $default != null:
return $default(_that.residentName,_that.profile,_that.profileDetails,_that.residentStatus,_that.latestLeaseId,_that.latestLeaseStatus,_that.latestMoveInId,_that.latestMoveInStatus,_that.currentLeaseId,_that.currentLeaseEndDate,_that.daysToExpiry,_that.currentUnitId,_that.currentUnitName,_that.communityId,_that.communityName,_that.activeRenewalId,_that.activeRenewalStatus,_that.activeMoveOutId,_that.activeMoveOutStatus);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'resident_name')  String residentName,  Profile profile, @JsonKey(name: 'profile_details')  ProfileDetails? profileDetails, @JsonKey(name: 'resident_status')  ResidentStatus residentStatus, @JsonKey(name: 'latest_lease_id')  String? latestLeaseId, @JsonKey(name: 'latest_lease_status')  LeaseStatus? latestLeaseStatus, @JsonKey(name: 'latest_move_in_id')  String? latestMoveInId, @JsonKey(name: 'latest_move_in_status')  LeaseMovementStatus? latestMoveInStatus, @JsonKey(name: 'current_lease_id')  String? currentLeaseId, @JsonKey(name: 'current_lease_end_date')  DateTime? currentLeaseEndDate, @JsonKey(name: 'days_to_expiry')  int? daysToExpiry, @JsonKey(name: 'current_unit_id')  String? currentUnitId, @JsonKey(name: 'current_unit_name')  String? currentUnitName, @JsonKey(name: 'community_id')  String? communityId, @JsonKey(name: 'community_name')  String? communityName, @JsonKey(name: 'active_renewal_id')  String? activeRenewalId, @JsonKey(name: 'active_renewal_status')  LeaseRenewalStatus? activeRenewalStatus, @JsonKey(name: 'active_move_out_id')  String? activeMoveOutId, @JsonKey(name: 'active_move_out_status')  LeaseMoveOutStatus? activeMoveOutStatus)  $default,) {final _that = this;
switch (_that) {
case _ResidentListResponse():
return $default(_that.residentName,_that.profile,_that.profileDetails,_that.residentStatus,_that.latestLeaseId,_that.latestLeaseStatus,_that.latestMoveInId,_that.latestMoveInStatus,_that.currentLeaseId,_that.currentLeaseEndDate,_that.daysToExpiry,_that.currentUnitId,_that.currentUnitName,_that.communityId,_that.communityName,_that.activeRenewalId,_that.activeRenewalStatus,_that.activeMoveOutId,_that.activeMoveOutStatus);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'resident_name')  String residentName,  Profile profile, @JsonKey(name: 'profile_details')  ProfileDetails? profileDetails, @JsonKey(name: 'resident_status')  ResidentStatus residentStatus, @JsonKey(name: 'latest_lease_id')  String? latestLeaseId, @JsonKey(name: 'latest_lease_status')  LeaseStatus? latestLeaseStatus, @JsonKey(name: 'latest_move_in_id')  String? latestMoveInId, @JsonKey(name: 'latest_move_in_status')  LeaseMovementStatus? latestMoveInStatus, @JsonKey(name: 'current_lease_id')  String? currentLeaseId, @JsonKey(name: 'current_lease_end_date')  DateTime? currentLeaseEndDate, @JsonKey(name: 'days_to_expiry')  int? daysToExpiry, @JsonKey(name: 'current_unit_id')  String? currentUnitId, @JsonKey(name: 'current_unit_name')  String? currentUnitName, @JsonKey(name: 'community_id')  String? communityId, @JsonKey(name: 'community_name')  String? communityName, @JsonKey(name: 'active_renewal_id')  String? activeRenewalId, @JsonKey(name: 'active_renewal_status')  LeaseRenewalStatus? activeRenewalStatus, @JsonKey(name: 'active_move_out_id')  String? activeMoveOutId, @JsonKey(name: 'active_move_out_status')  LeaseMoveOutStatus? activeMoveOutStatus)?  $default,) {final _that = this;
switch (_that) {
case _ResidentListResponse() when $default != null:
return $default(_that.residentName,_that.profile,_that.profileDetails,_that.residentStatus,_that.latestLeaseId,_that.latestLeaseStatus,_that.latestMoveInId,_that.latestMoveInStatus,_that.currentLeaseId,_that.currentLeaseEndDate,_that.daysToExpiry,_that.currentUnitId,_that.currentUnitName,_that.communityId,_that.communityName,_that.activeRenewalId,_that.activeRenewalStatus,_that.activeMoveOutId,_that.activeMoveOutStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResidentListResponse implements ResidentListResponse {
  const _ResidentListResponse({@JsonKey(name: 'resident_name') required this.residentName, required this.profile, @JsonKey(name: 'profile_details') this.profileDetails, @JsonKey(name: 'resident_status') required this.residentStatus, @JsonKey(name: 'latest_lease_id') this.latestLeaseId, @JsonKey(name: 'latest_lease_status') this.latestLeaseStatus, @JsonKey(name: 'latest_move_in_id') this.latestMoveInId, @JsonKey(name: 'latest_move_in_status') this.latestMoveInStatus, @JsonKey(name: 'current_lease_id') this.currentLeaseId, @JsonKey(name: 'current_lease_end_date') this.currentLeaseEndDate, @JsonKey(name: 'days_to_expiry') this.daysToExpiry, @JsonKey(name: 'current_unit_id') this.currentUnitId, @JsonKey(name: 'current_unit_name') this.currentUnitName, @JsonKey(name: 'community_id') this.communityId, @JsonKey(name: 'community_name') this.communityName, @JsonKey(name: 'active_renewal_id') this.activeRenewalId, @JsonKey(name: 'active_renewal_status') this.activeRenewalStatus, @JsonKey(name: 'active_move_out_id') this.activeMoveOutId, @JsonKey(name: 'active_move_out_status') this.activeMoveOutStatus});
  factory _ResidentListResponse.fromJson(Map<String, dynamic> json) => _$ResidentListResponseFromJson(json);

@override@JsonKey(name: 'resident_name') final  String residentName;
@override final  Profile profile;
@override@JsonKey(name: 'profile_details') final  ProfileDetails? profileDetails;
@override@JsonKey(name: 'resident_status') final  ResidentStatus residentStatus;
@override@JsonKey(name: 'latest_lease_id') final  String? latestLeaseId;
@override@JsonKey(name: 'latest_lease_status') final  LeaseStatus? latestLeaseStatus;
@override@JsonKey(name: 'latest_move_in_id') final  String? latestMoveInId;
@override@JsonKey(name: 'latest_move_in_status') final  LeaseMovementStatus? latestMoveInStatus;
@override@JsonKey(name: 'current_lease_id') final  String? currentLeaseId;
@override@JsonKey(name: 'current_lease_end_date') final  DateTime? currentLeaseEndDate;
@override@JsonKey(name: 'days_to_expiry') final  int? daysToExpiry;
@override@JsonKey(name: 'current_unit_id') final  String? currentUnitId;
@override@JsonKey(name: 'current_unit_name') final  String? currentUnitName;
@override@JsonKey(name: 'community_id') final  String? communityId;
@override@JsonKey(name: 'community_name') final  String? communityName;
@override@JsonKey(name: 'active_renewal_id') final  String? activeRenewalId;
@override@JsonKey(name: 'active_renewal_status') final  LeaseRenewalStatus? activeRenewalStatus;
@override@JsonKey(name: 'active_move_out_id') final  String? activeMoveOutId;
@override@JsonKey(name: 'active_move_out_status') final  LeaseMoveOutStatus? activeMoveOutStatus;

/// Create a copy of ResidentListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResidentListResponseCopyWith<_ResidentListResponse> get copyWith => __$ResidentListResponseCopyWithImpl<_ResidentListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResidentListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResidentListResponse&&(identical(other.residentName, residentName) || other.residentName == residentName)&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.profileDetails, profileDetails) || other.profileDetails == profileDetails)&&(identical(other.residentStatus, residentStatus) || other.residentStatus == residentStatus)&&(identical(other.latestLeaseId, latestLeaseId) || other.latestLeaseId == latestLeaseId)&&(identical(other.latestLeaseStatus, latestLeaseStatus) || other.latestLeaseStatus == latestLeaseStatus)&&(identical(other.latestMoveInId, latestMoveInId) || other.latestMoveInId == latestMoveInId)&&(identical(other.latestMoveInStatus, latestMoveInStatus) || other.latestMoveInStatus == latestMoveInStatus)&&(identical(other.currentLeaseId, currentLeaseId) || other.currentLeaseId == currentLeaseId)&&(identical(other.currentLeaseEndDate, currentLeaseEndDate) || other.currentLeaseEndDate == currentLeaseEndDate)&&(identical(other.daysToExpiry, daysToExpiry) || other.daysToExpiry == daysToExpiry)&&(identical(other.currentUnitId, currentUnitId) || other.currentUnitId == currentUnitId)&&(identical(other.currentUnitName, currentUnitName) || other.currentUnitName == currentUnitName)&&(identical(other.communityId, communityId) || other.communityId == communityId)&&(identical(other.communityName, communityName) || other.communityName == communityName)&&(identical(other.activeRenewalId, activeRenewalId) || other.activeRenewalId == activeRenewalId)&&(identical(other.activeRenewalStatus, activeRenewalStatus) || other.activeRenewalStatus == activeRenewalStatus)&&(identical(other.activeMoveOutId, activeMoveOutId) || other.activeMoveOutId == activeMoveOutId)&&(identical(other.activeMoveOutStatus, activeMoveOutStatus) || other.activeMoveOutStatus == activeMoveOutStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,residentName,profile,profileDetails,residentStatus,latestLeaseId,latestLeaseStatus,latestMoveInId,latestMoveInStatus,currentLeaseId,currentLeaseEndDate,daysToExpiry,currentUnitId,currentUnitName,communityId,communityName,activeRenewalId,activeRenewalStatus,activeMoveOutId,activeMoveOutStatus]);
}

@override
String toString() {
    return 'ResidentListResponse(residentName: $residentName, profile: $profile, profileDetails: $profileDetails, residentStatus: $residentStatus, latestLeaseId: $latestLeaseId, latestLeaseStatus: $latestLeaseStatus, latestMoveInId: $latestMoveInId, latestMoveInStatus: $latestMoveInStatus, currentLeaseId: $currentLeaseId, currentLeaseEndDate: $currentLeaseEndDate, daysToExpiry: $daysToExpiry, currentUnitId: $currentUnitId, currentUnitName: $currentUnitName, communityId: $communityId, communityName: $communityName, activeRenewalId: $activeRenewalId, activeRenewalStatus: $activeRenewalStatus, activeMoveOutId: $activeMoveOutId, activeMoveOutStatus: $activeMoveOutStatus)';
}


}

/// @nodoc
abstract mixin class _$ResidentListResponseCopyWith<$Res> implements $ResidentListResponseCopyWith<$Res> {
  factory _$ResidentListResponseCopyWith(_ResidentListResponse value, $Res Function(_ResidentListResponse) _then) = __$ResidentListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'resident_name') String residentName, Profile profile,@JsonKey(name: 'profile_details') ProfileDetails? profileDetails,@JsonKey(name: 'resident_status') ResidentStatus residentStatus,@JsonKey(name: 'latest_lease_id') String? latestLeaseId,@JsonKey(name: 'latest_lease_status') LeaseStatus? latestLeaseStatus,@JsonKey(name: 'latest_move_in_id') String? latestMoveInId,@JsonKey(name: 'latest_move_in_status') LeaseMovementStatus? latestMoveInStatus,@JsonKey(name: 'current_lease_id') String? currentLeaseId,@JsonKey(name: 'current_lease_end_date') DateTime? currentLeaseEndDate,@JsonKey(name: 'days_to_expiry') int? daysToExpiry,@JsonKey(name: 'current_unit_id') String? currentUnitId,@JsonKey(name: 'current_unit_name') String? currentUnitName,@JsonKey(name: 'community_id') String? communityId,@JsonKey(name: 'community_name') String? communityName,@JsonKey(name: 'active_renewal_id') String? activeRenewalId,@JsonKey(name: 'active_renewal_status') LeaseRenewalStatus? activeRenewalStatus,@JsonKey(name: 'active_move_out_id') String? activeMoveOutId,@JsonKey(name: 'active_move_out_status') LeaseMoveOutStatus? activeMoveOutStatus
});


@override $ProfileCopyWith<$Res> get profile;@override $ProfileDetailsCopyWith<$Res>? get profileDetails;

}
/// @nodoc
class __$ResidentListResponseCopyWithImpl<$Res>
    implements _$ResidentListResponseCopyWith<$Res> {
  __$ResidentListResponseCopyWithImpl(this._self, this._then);

  final _ResidentListResponse _self;
  final $Res Function(_ResidentListResponse) _then;

/// Create a copy of ResidentListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? residentName = null,Object? profile = null,Object? profileDetails = freezed,Object? residentStatus = null,Object? latestLeaseId = freezed,Object? latestLeaseStatus = freezed,Object? latestMoveInId = freezed,Object? latestMoveInStatus = freezed,Object? currentLeaseId = freezed,Object? currentLeaseEndDate = freezed,Object? daysToExpiry = freezed,Object? currentUnitId = freezed,Object? currentUnitName = freezed,Object? communityId = freezed,Object? communityName = freezed,Object? activeRenewalId = freezed,Object? activeRenewalStatus = freezed,Object? activeMoveOutId = freezed,Object? activeMoveOutStatus = freezed,}) {
  return _then(_ResidentListResponse(
residentName: null == residentName ? _self.residentName : residentName // ignore: cast_nullable_to_non_nullable
as String,profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile,profileDetails: freezed == profileDetails ? _self.profileDetails : profileDetails // ignore: cast_nullable_to_non_nullable
as ProfileDetails?,residentStatus: null == residentStatus ? _self.residentStatus : residentStatus // ignore: cast_nullable_to_non_nullable
as ResidentStatus,latestLeaseId: freezed == latestLeaseId ? _self.latestLeaseId : latestLeaseId // ignore: cast_nullable_to_non_nullable
as String?,latestLeaseStatus: freezed == latestLeaseStatus ? _self.latestLeaseStatus : latestLeaseStatus // ignore: cast_nullable_to_non_nullable
as LeaseStatus?,latestMoveInId: freezed == latestMoveInId ? _self.latestMoveInId : latestMoveInId // ignore: cast_nullable_to_non_nullable
as String?,latestMoveInStatus: freezed == latestMoveInStatus ? _self.latestMoveInStatus : latestMoveInStatus // ignore: cast_nullable_to_non_nullable
as LeaseMovementStatus?,currentLeaseId: freezed == currentLeaseId ? _self.currentLeaseId : currentLeaseId // ignore: cast_nullable_to_non_nullable
as String?,currentLeaseEndDate: freezed == currentLeaseEndDate ? _self.currentLeaseEndDate : currentLeaseEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,daysToExpiry: freezed == daysToExpiry ? _self.daysToExpiry : daysToExpiry // ignore: cast_nullable_to_non_nullable
as int?,currentUnitId: freezed == currentUnitId ? _self.currentUnitId : currentUnitId // ignore: cast_nullable_to_non_nullable
as String?,currentUnitName: freezed == currentUnitName ? _self.currentUnitName : currentUnitName // ignore: cast_nullable_to_non_nullable
as String?,communityId: freezed == communityId ? _self.communityId : communityId // ignore: cast_nullable_to_non_nullable
as String?,communityName: freezed == communityName ? _self.communityName : communityName // ignore: cast_nullable_to_non_nullable
as String?,activeRenewalId: freezed == activeRenewalId ? _self.activeRenewalId : activeRenewalId // ignore: cast_nullable_to_non_nullable
as String?,activeRenewalStatus: freezed == activeRenewalStatus ? _self.activeRenewalStatus : activeRenewalStatus // ignore: cast_nullable_to_non_nullable
as LeaseRenewalStatus?,activeMoveOutId: freezed == activeMoveOutId ? _self.activeMoveOutId : activeMoveOutId // ignore: cast_nullable_to_non_nullable
as String?,activeMoveOutStatus: freezed == activeMoveOutStatus ? _self.activeMoveOutStatus : activeMoveOutStatus // ignore: cast_nullable_to_non_nullable
as LeaseMoveOutStatus?,
  ));
}

/// Create a copy of ResidentListResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res> get profile {
  
  return $ProfileCopyWith<$Res>(_self.profile, (value) {
    return _then(_self.copyWith(profile: value));
  });
}/// Create a copy of ResidentListResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileDetailsCopyWith<$Res>? get profileDetails {
    if (_self.profileDetails == null) {
    return null;
  }

  return $ProfileDetailsCopyWith<$Res>(_self.profileDetails!, (value) {
    return _then(_self.copyWith(profileDetails: value));
  });
}
}

// dart format on
