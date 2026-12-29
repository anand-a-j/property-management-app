// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tenant_onboarding_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TenantOnboardingData {

 LeaseMovement get movement; Lease get lease; Profile get profile;@JsonKey(name: 'profile_details') ProfileDetails? get profileDetails;@JsonKey(name: 'unit_name') String? get unitName;@JsonKey(name: 'community_name') String? get communityName;@JsonKey(name: 'co_occupants') List<LeaseCoOccupant> get coOccupants; List<LeaseVehicle> get vehicles;
/// Create a copy of TenantOnboardingData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TenantOnboardingDataCopyWith<TenantOnboardingData> get copyWith => _$TenantOnboardingDataCopyWithImpl<TenantOnboardingData>(this as TenantOnboardingData, _$identity);

  /// Serializes this TenantOnboardingData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TenantOnboardingData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TenantOnboardingData&&(identical(other.movement, _this.movement) || other.movement == _this.movement)&&(identical(other.lease, _this.lease) || other.lease == _this.lease)&&(identical(other.profile, _this.profile) || other.profile == _this.profile)&&(identical(other.profileDetails, _this.profileDetails) || other.profileDetails == _this.profileDetails)&&(identical(other.unitName, _this.unitName) || other.unitName == _this.unitName)&&(identical(other.communityName, _this.communityName) || other.communityName == _this.communityName)&&const DeepCollectionEquality().equals(other.coOccupants, _this.coOccupants)&&const DeepCollectionEquality().equals(other.vehicles, _this.vehicles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TenantOnboardingData;
  return Object.hash(runtimeType,_this.movement,_this.lease,_this.profile,_this.profileDetails,_this.unitName,_this.communityName,const DeepCollectionEquality().hash(_this.coOccupants),const DeepCollectionEquality().hash(_this.vehicles));
}

@override
String toString() {
  final _this = this as TenantOnboardingData;
  return 'TenantOnboardingData(movement: ${_this.movement}, lease: ${_this.lease}, profile: ${_this.profile}, profileDetails: ${_this.profileDetails}, unitName: ${_this.unitName}, communityName: ${_this.communityName}, coOccupants: ${_this.coOccupants}, vehicles: ${_this.vehicles})';
}


}

/// @nodoc
abstract mixin class $TenantOnboardingDataCopyWith<$Res>  {
  factory $TenantOnboardingDataCopyWith(TenantOnboardingData value, $Res Function(TenantOnboardingData) _then) = _$TenantOnboardingDataCopyWithImpl;
@useResult
$Res call({
 LeaseMovement movement, Lease lease, Profile profile,@JsonKey(name: 'profile_details') ProfileDetails? profileDetails,@JsonKey(name: 'unit_name') String? unitName,@JsonKey(name: 'community_name') String? communityName,@JsonKey(name: 'co_occupants') List<LeaseCoOccupant> coOccupants, List<LeaseVehicle> vehicles
});


$LeaseMovementCopyWith<$Res> get movement;$LeaseCopyWith<$Res> get lease;$ProfileCopyWith<$Res> get profile;$ProfileDetailsCopyWith<$Res>? get profileDetails;

}
/// @nodoc
class _$TenantOnboardingDataCopyWithImpl<$Res>
    implements $TenantOnboardingDataCopyWith<$Res> {
  _$TenantOnboardingDataCopyWithImpl(this._self, this._then);

  final TenantOnboardingData _self;
  final $Res Function(TenantOnboardingData) _then;

/// Create a copy of TenantOnboardingData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? movement = null,Object? lease = null,Object? profile = null,Object? profileDetails = freezed,Object? unitName = freezed,Object? communityName = freezed,Object? coOccupants = null,Object? vehicles = null,}) {
  return _then(TenantOnboardingData(
movement: null == movement ? _self.movement : movement // ignore: cast_nullable_to_non_nullable
as LeaseMovement,lease: null == lease ? _self.lease : lease // ignore: cast_nullable_to_non_nullable
as Lease,profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile,profileDetails: freezed == profileDetails ? _self.profileDetails : profileDetails // ignore: cast_nullable_to_non_nullable
as ProfileDetails?,unitName: freezed == unitName ? _self.unitName : unitName // ignore: cast_nullable_to_non_nullable
as String?,communityName: freezed == communityName ? _self.communityName : communityName // ignore: cast_nullable_to_non_nullable
as String?,coOccupants: null == coOccupants ? _self.coOccupants : coOccupants // ignore: cast_nullable_to_non_nullable
as List<LeaseCoOccupant>,vehicles: null == vehicles ? _self.vehicles : vehicles // ignore: cast_nullable_to_non_nullable
as List<LeaseVehicle>,
  ));
}
/// Create a copy of TenantOnboardingData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaseMovementCopyWith<$Res> get movement {
  
  return $LeaseMovementCopyWith<$Res>(_self.movement, (value) {
    return _then(_self.copyWith(movement: value));
  });
}/// Create a copy of TenantOnboardingData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaseCopyWith<$Res> get lease {
  
  return $LeaseCopyWith<$Res>(_self.lease, (value) {
    return _then(_self.copyWith(lease: value));
  });
}/// Create a copy of TenantOnboardingData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res> get profile {
  
  return $ProfileCopyWith<$Res>(_self.profile, (value) {
    return _then(_self.copyWith(profile: value));
  });
}/// Create a copy of TenantOnboardingData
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


/// Adds pattern-matching-related methods to [TenantOnboardingData].
extension TenantOnboardingDataPatterns on TenantOnboardingData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TenantOnboardingData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TenantOnboardingData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TenantOnboardingData value)  $default,){
final _that = this;
switch (_that) {
case _TenantOnboardingData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TenantOnboardingData value)?  $default,){
final _that = this;
switch (_that) {
case _TenantOnboardingData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LeaseMovement movement,  Lease lease,  Profile profile, @JsonKey(name: 'profile_details')  ProfileDetails? profileDetails, @JsonKey(name: 'unit_name')  String? unitName, @JsonKey(name: 'community_name')  String? communityName, @JsonKey(name: 'co_occupants')  List<LeaseCoOccupant> coOccupants,  List<LeaseVehicle> vehicles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TenantOnboardingData() when $default != null:
return $default(_that.movement,_that.lease,_that.profile,_that.profileDetails,_that.unitName,_that.communityName,_that.coOccupants,_that.vehicles);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LeaseMovement movement,  Lease lease,  Profile profile, @JsonKey(name: 'profile_details')  ProfileDetails? profileDetails, @JsonKey(name: 'unit_name')  String? unitName, @JsonKey(name: 'community_name')  String? communityName, @JsonKey(name: 'co_occupants')  List<LeaseCoOccupant> coOccupants,  List<LeaseVehicle> vehicles)  $default,) {final _that = this;
switch (_that) {
case _TenantOnboardingData():
return $default(_that.movement,_that.lease,_that.profile,_that.profileDetails,_that.unitName,_that.communityName,_that.coOccupants,_that.vehicles);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LeaseMovement movement,  Lease lease,  Profile profile, @JsonKey(name: 'profile_details')  ProfileDetails? profileDetails, @JsonKey(name: 'unit_name')  String? unitName, @JsonKey(name: 'community_name')  String? communityName, @JsonKey(name: 'co_occupants')  List<LeaseCoOccupant> coOccupants,  List<LeaseVehicle> vehicles)?  $default,) {final _that = this;
switch (_that) {
case _TenantOnboardingData() when $default != null:
return $default(_that.movement,_that.lease,_that.profile,_that.profileDetails,_that.unitName,_that.communityName,_that.coOccupants,_that.vehicles);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TenantOnboardingData implements TenantOnboardingData {
  const _TenantOnboardingData({required this.movement, required this.lease, required this.profile, @JsonKey(name: 'profile_details') this.profileDetails, @JsonKey(name: 'unit_name') this.unitName, @JsonKey(name: 'community_name') this.communityName, @JsonKey(name: 'co_occupants')  List<LeaseCoOccupant> coOccupants = const [],  List<LeaseVehicle> vehicles = const []}): _coOccupants = coOccupants,_vehicles = vehicles;
  factory _TenantOnboardingData.fromJson(Map<String, dynamic> json) => _$TenantOnboardingDataFromJson(json);

@override final  LeaseMovement movement;
@override final  Lease lease;
@override final  Profile profile;
@override@JsonKey(name: 'profile_details') final  ProfileDetails? profileDetails;
@override@JsonKey(name: 'unit_name') final  String? unitName;
@override@JsonKey(name: 'community_name') final  String? communityName;
 final  List<LeaseCoOccupant> _coOccupants;
@override@JsonKey(name: 'co_occupants') List<LeaseCoOccupant> get coOccupants {
  if (_coOccupants is EqualUnmodifiableListView) return _coOccupants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_coOccupants);
}

 final  List<LeaseVehicle> _vehicles;
@override@JsonKey() List<LeaseVehicle> get vehicles {
  if (_vehicles is EqualUnmodifiableListView) return _vehicles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_vehicles);
}


/// Create a copy of TenantOnboardingData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TenantOnboardingDataCopyWith<_TenantOnboardingData> get copyWith => __$TenantOnboardingDataCopyWithImpl<_TenantOnboardingData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TenantOnboardingDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TenantOnboardingData&&(identical(other.movement, movement) || other.movement == movement)&&(identical(other.lease, lease) || other.lease == lease)&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.profileDetails, profileDetails) || other.profileDetails == profileDetails)&&(identical(other.unitName, unitName) || other.unitName == unitName)&&(identical(other.communityName, communityName) || other.communityName == communityName)&&const DeepCollectionEquality().equals(other.coOccupants, _coOccupants)&&const DeepCollectionEquality().equals(other.vehicles, _vehicles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,movement,lease,profile,profileDetails,unitName,communityName,const DeepCollectionEquality().hash(_coOccupants),const DeepCollectionEquality().hash(_vehicles));
}

@override
String toString() {
    return 'TenantOnboardingData(movement: $movement, lease: $lease, profile: $profile, profileDetails: $profileDetails, unitName: $unitName, communityName: $communityName, coOccupants: $coOccupants, vehicles: $vehicles)';
}


}

/// @nodoc
abstract mixin class _$TenantOnboardingDataCopyWith<$Res> implements $TenantOnboardingDataCopyWith<$Res> {
  factory _$TenantOnboardingDataCopyWith(_TenantOnboardingData value, $Res Function(_TenantOnboardingData) _then) = __$TenantOnboardingDataCopyWithImpl;
@override @useResult
$Res call({
 LeaseMovement movement, Lease lease, Profile profile,@JsonKey(name: 'profile_details') ProfileDetails? profileDetails,@JsonKey(name: 'unit_name') String? unitName,@JsonKey(name: 'community_name') String? communityName,@JsonKey(name: 'co_occupants') List<LeaseCoOccupant> coOccupants, List<LeaseVehicle> vehicles
});


@override $LeaseMovementCopyWith<$Res> get movement;@override $LeaseCopyWith<$Res> get lease;@override $ProfileCopyWith<$Res> get profile;@override $ProfileDetailsCopyWith<$Res>? get profileDetails;

}
/// @nodoc
class __$TenantOnboardingDataCopyWithImpl<$Res>
    implements _$TenantOnboardingDataCopyWith<$Res> {
  __$TenantOnboardingDataCopyWithImpl(this._self, this._then);

  final _TenantOnboardingData _self;
  final $Res Function(_TenantOnboardingData) _then;

/// Create a copy of TenantOnboardingData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? movement = null,Object? lease = null,Object? profile = null,Object? profileDetails = freezed,Object? unitName = freezed,Object? communityName = freezed,Object? coOccupants = null,Object? vehicles = null,}) {
  return _then(_TenantOnboardingData(
movement: null == movement ? _self.movement : movement // ignore: cast_nullable_to_non_nullable
as LeaseMovement,lease: null == lease ? _self.lease : lease // ignore: cast_nullable_to_non_nullable
as Lease,profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile,profileDetails: freezed == profileDetails ? _self.profileDetails : profileDetails // ignore: cast_nullable_to_non_nullable
as ProfileDetails?,unitName: freezed == unitName ? _self.unitName : unitName // ignore: cast_nullable_to_non_nullable
as String?,communityName: freezed == communityName ? _self.communityName : communityName // ignore: cast_nullable_to_non_nullable
as String?,coOccupants: null == coOccupants ? _self._coOccupants : coOccupants // ignore: cast_nullable_to_non_nullable
as List<LeaseCoOccupant>,vehicles: null == vehicles ? _self._vehicles : vehicles // ignore: cast_nullable_to_non_nullable
as List<LeaseVehicle>,
  ));
}

/// Create a copy of TenantOnboardingData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaseMovementCopyWith<$Res> get movement {
  
  return $LeaseMovementCopyWith<$Res>(_self.movement, (value) {
    return _then(_self.copyWith(movement: value));
  });
}/// Create a copy of TenantOnboardingData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaseCopyWith<$Res> get lease {
  
  return $LeaseCopyWith<$Res>(_self.lease, (value) {
    return _then(_self.copyWith(lease: value));
  });
}/// Create a copy of TenantOnboardingData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res> get profile {
  
  return $ProfileCopyWith<$Res>(_self.profile, (value) {
    return _then(_self.copyWith(profile: value));
  });
}/// Create a copy of TenantOnboardingData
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
