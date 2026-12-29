// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Profile {

@HiveField(0) String get id;@HiveField(1) String get name;@HiveField(2) String get email;@HiveField(3) String? get phone;@HiveField(4) UserRole get role;@HiveField(5)@JsonKey(name: 'created_at') DateTime? get createdAt;@HiveField(6)@JsonKey(name: 'updated_at') DateTime? get updatedAt;@HiveField(7)@JsonKey(name: 'deleted_at') DateTime? get deletedAt;@HiveField(8)@JsonKey(name: 'org_id') String? get orgId;@HiveField(9)@JsonKey(name: 'profile_details') ProfileDetails? get profileDetails;
/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileCopyWith<Profile> get copyWith => _$ProfileCopyWithImpl<Profile>(this as Profile, _$identity);

  /// Serializes this Profile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Profile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Profile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.profileDetails, _this.profileDetails) || other.profileDetails == _this.profileDetails));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Profile;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.phone,_this.role,_this.createdAt,_this.updatedAt,_this.deletedAt,_this.orgId,_this.profileDetails);
}

@override
String toString() {
  final _this = this as Profile;
  return 'Profile(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, phone: ${_this.phone}, role: ${_this.role}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, deletedAt: ${_this.deletedAt}, orgId: ${_this.orgId}, profileDetails: ${_this.profileDetails})';
}


}

/// @nodoc
abstract mixin class $ProfileCopyWith<$Res>  {
  factory $ProfileCopyWith(Profile value, $Res Function(Profile) _then) = _$ProfileCopyWithImpl;
@useResult
$Res call({
@HiveField(0) String id,@HiveField(1) String name,@HiveField(2) String email,@HiveField(3) String? phone,@HiveField(4) UserRole role,@HiveField(5)@JsonKey(name: 'created_at') DateTime? createdAt,@HiveField(6)@JsonKey(name: 'updated_at') DateTime? updatedAt,@HiveField(7)@JsonKey(name: 'deleted_at') DateTime? deletedAt,@HiveField(8)@JsonKey(name: 'org_id') String? orgId,@HiveField(9)@JsonKey(name: 'profile_details') ProfileDetails? profileDetails
});


$ProfileDetailsCopyWith<$Res>? get profileDetails;

}
/// @nodoc
class _$ProfileCopyWithImpl<$Res>
    implements $ProfileCopyWith<$Res> {
  _$ProfileCopyWithImpl(this._self, this._then);

  final Profile _self;
  final $Res Function(Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? phone = freezed,Object? role = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? deletedAt = freezed,Object? orgId = freezed,Object? profileDetails = freezed,}) {
  return _then(Profile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as UserRole,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,orgId: freezed == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as String?,profileDetails: freezed == profileDetails ? _self.profileDetails : profileDetails // ignore: cast_nullable_to_non_nullable
as ProfileDetails?,
  ));
}
/// Create a copy of Profile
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


/// Adds pattern-matching-related methods to [Profile].
extension ProfilePatterns on Profile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Profile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Profile value)  $default,){
final _that = this;
switch (_that) {
case _Profile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Profile value)?  $default,){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@HiveField(0)  String id, @HiveField(1)  String name, @HiveField(2)  String email, @HiveField(3)  String? phone, @HiveField(4)  UserRole role, @HiveField(5)@JsonKey(name: 'created_at')  DateTime? createdAt, @HiveField(6)@JsonKey(name: 'updated_at')  DateTime? updatedAt, @HiveField(7)@JsonKey(name: 'deleted_at')  DateTime? deletedAt, @HiveField(8)@JsonKey(name: 'org_id')  String? orgId, @HiveField(9)@JsonKey(name: 'profile_details')  ProfileDetails? profileDetails)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.phone,_that.role,_that.createdAt,_that.updatedAt,_that.deletedAt,_that.orgId,_that.profileDetails);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@HiveField(0)  String id, @HiveField(1)  String name, @HiveField(2)  String email, @HiveField(3)  String? phone, @HiveField(4)  UserRole role, @HiveField(5)@JsonKey(name: 'created_at')  DateTime? createdAt, @HiveField(6)@JsonKey(name: 'updated_at')  DateTime? updatedAt, @HiveField(7)@JsonKey(name: 'deleted_at')  DateTime? deletedAt, @HiveField(8)@JsonKey(name: 'org_id')  String? orgId, @HiveField(9)@JsonKey(name: 'profile_details')  ProfileDetails? profileDetails)  $default,) {final _that = this;
switch (_that) {
case _Profile():
return $default(_that.id,_that.name,_that.email,_that.phone,_that.role,_that.createdAt,_that.updatedAt,_that.deletedAt,_that.orgId,_that.profileDetails);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@HiveField(0)  String id, @HiveField(1)  String name, @HiveField(2)  String email, @HiveField(3)  String? phone, @HiveField(4)  UserRole role, @HiveField(5)@JsonKey(name: 'created_at')  DateTime? createdAt, @HiveField(6)@JsonKey(name: 'updated_at')  DateTime? updatedAt, @HiveField(7)@JsonKey(name: 'deleted_at')  DateTime? deletedAt, @HiveField(8)@JsonKey(name: 'org_id')  String? orgId, @HiveField(9)@JsonKey(name: 'profile_details')  ProfileDetails? profileDetails)?  $default,) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.phone,_that.role,_that.createdAt,_that.updatedAt,_that.deletedAt,_that.orgId,_that.profileDetails);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Profile implements Profile {
  const _Profile({@HiveField(0) required this.id, @HiveField(1) required this.name, @HiveField(2) required this.email, @HiveField(3) this.phone, @HiveField(4) required this.role, @HiveField(5)@JsonKey(name: 'created_at') this.createdAt, @HiveField(6)@JsonKey(name: 'updated_at') this.updatedAt, @HiveField(7)@JsonKey(name: 'deleted_at') this.deletedAt, @HiveField(8)@JsonKey(name: 'org_id') this.orgId, @HiveField(9)@JsonKey(name: 'profile_details') this.profileDetails});
  factory _Profile.fromJson(Map<String, dynamic> json) => _$ProfileFromJson(json);

@override@HiveField(0) final  String id;
@override@HiveField(1) final  String name;
@override@HiveField(2) final  String email;
@override@HiveField(3) final  String? phone;
@override@HiveField(4) final  UserRole role;
@override@HiveField(5)@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@HiveField(6)@JsonKey(name: 'updated_at') final  DateTime? updatedAt;
@override@HiveField(7)@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;
@override@HiveField(8)@JsonKey(name: 'org_id') final  String? orgId;
@override@HiveField(9)@JsonKey(name: 'profile_details') final  ProfileDetails? profileDetails;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileCopyWith<_Profile> get copyWith => __$ProfileCopyWithImpl<_Profile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Profile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.role, role) || other.role == role)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.profileDetails, profileDetails) || other.profileDetails == profileDetails));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,phone,role,createdAt,updatedAt,deletedAt,orgId,profileDetails);
}

@override
String toString() {
    return 'Profile(id: $id, name: $name, email: $email, phone: $phone, role: $role, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt, orgId: $orgId, profileDetails: $profileDetails)';
}


}

/// @nodoc
abstract mixin class _$ProfileCopyWith<$Res> implements $ProfileCopyWith<$Res> {
  factory _$ProfileCopyWith(_Profile value, $Res Function(_Profile) _then) = __$ProfileCopyWithImpl;
@override @useResult
$Res call({
@HiveField(0) String id,@HiveField(1) String name,@HiveField(2) String email,@HiveField(3) String? phone,@HiveField(4) UserRole role,@HiveField(5)@JsonKey(name: 'created_at') DateTime? createdAt,@HiveField(6)@JsonKey(name: 'updated_at') DateTime? updatedAt,@HiveField(7)@JsonKey(name: 'deleted_at') DateTime? deletedAt,@HiveField(8)@JsonKey(name: 'org_id') String? orgId,@HiveField(9)@JsonKey(name: 'profile_details') ProfileDetails? profileDetails
});


@override $ProfileDetailsCopyWith<$Res>? get profileDetails;

}
/// @nodoc
class __$ProfileCopyWithImpl<$Res>
    implements _$ProfileCopyWith<$Res> {
  __$ProfileCopyWithImpl(this._self, this._then);

  final _Profile _self;
  final $Res Function(_Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? phone = freezed,Object? role = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? deletedAt = freezed,Object? orgId = freezed,Object? profileDetails = freezed,}) {
  return _then(_Profile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as UserRole,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,orgId: freezed == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as String?,profileDetails: freezed == profileDetails ? _self.profileDetails : profileDetails // ignore: cast_nullable_to_non_nullable
as ProfileDetails?,
  ));
}

/// Create a copy of Profile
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
