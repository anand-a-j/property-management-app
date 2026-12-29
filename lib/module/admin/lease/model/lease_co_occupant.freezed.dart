// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lease_co_occupant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaseCoOccupant {

 String? get id;@JsonKey(name: 'lease_id') String? get leaseId;@JsonKey(name: 'movement_id') String? get movementId; String get name; String? get relationship; String? get phone;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of LeaseCoOccupant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaseCoOccupantCopyWith<LeaseCoOccupant> get copyWith => _$LeaseCoOccupantCopyWithImpl<LeaseCoOccupant>(this as LeaseCoOccupant, _$identity);

  /// Serializes this LeaseCoOccupant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaseCoOccupant;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaseCoOccupant&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.leaseId, _this.leaseId) || other.leaseId == _this.leaseId)&&(identical(other.movementId, _this.movementId) || other.movementId == _this.movementId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.relationship, _this.relationship) || other.relationship == _this.relationship)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaseCoOccupant;
  return Object.hash(runtimeType,_this.id,_this.leaseId,_this.movementId,_this.name,_this.relationship,_this.phone,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as LeaseCoOccupant;
  return 'LeaseCoOccupant(id: ${_this.id}, leaseId: ${_this.leaseId}, movementId: ${_this.movementId}, name: ${_this.name}, relationship: ${_this.relationship}, phone: ${_this.phone}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $LeaseCoOccupantCopyWith<$Res>  {
  factory $LeaseCoOccupantCopyWith(LeaseCoOccupant value, $Res Function(LeaseCoOccupant) _then) = _$LeaseCoOccupantCopyWithImpl;
@useResult
$Res call({
 String? id,@JsonKey(name: 'lease_id') String? leaseId,@JsonKey(name: 'movement_id') String? movementId, String name, String? relationship, String? phone,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$LeaseCoOccupantCopyWithImpl<$Res>
    implements $LeaseCoOccupantCopyWith<$Res> {
  _$LeaseCoOccupantCopyWithImpl(this._self, this._then);

  final LeaseCoOccupant _self;
  final $Res Function(LeaseCoOccupant) _then;

/// Create a copy of LeaseCoOccupant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? leaseId = freezed,Object? movementId = freezed,Object? name = null,Object? relationship = freezed,Object? phone = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(LeaseCoOccupant(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,leaseId: freezed == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String?,movementId: freezed == movementId ? _self.movementId : movementId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,relationship: freezed == relationship ? _self.relationship : relationship // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaseCoOccupant].
extension LeaseCoOccupantPatterns on LeaseCoOccupant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaseCoOccupant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaseCoOccupant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaseCoOccupant value)  $default,){
final _that = this;
switch (_that) {
case _LeaseCoOccupant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaseCoOccupant value)?  $default,){
final _that = this;
switch (_that) {
case _LeaseCoOccupant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id, @JsonKey(name: 'lease_id')  String? leaseId, @JsonKey(name: 'movement_id')  String? movementId,  String name,  String? relationship,  String? phone, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaseCoOccupant() when $default != null:
return $default(_that.id,_that.leaseId,_that.movementId,_that.name,_that.relationship,_that.phone,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id, @JsonKey(name: 'lease_id')  String? leaseId, @JsonKey(name: 'movement_id')  String? movementId,  String name,  String? relationship,  String? phone, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _LeaseCoOccupant():
return $default(_that.id,_that.leaseId,_that.movementId,_that.name,_that.relationship,_that.phone,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id, @JsonKey(name: 'lease_id')  String? leaseId, @JsonKey(name: 'movement_id')  String? movementId,  String name,  String? relationship,  String? phone, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _LeaseCoOccupant() when $default != null:
return $default(_that.id,_that.leaseId,_that.movementId,_that.name,_that.relationship,_that.phone,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaseCoOccupant implements LeaseCoOccupant {
  const _LeaseCoOccupant({this.id, @JsonKey(name: 'lease_id') this.leaseId, @JsonKey(name: 'movement_id') this.movementId, required this.name, this.relationship, this.phone, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt});
  factory _LeaseCoOccupant.fromJson(Map<String, dynamic> json) => _$LeaseCoOccupantFromJson(json);

@override final  String? id;
@override@JsonKey(name: 'lease_id') final  String? leaseId;
@override@JsonKey(name: 'movement_id') final  String? movementId;
@override final  String name;
@override final  String? relationship;
@override final  String? phone;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of LeaseCoOccupant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaseCoOccupantCopyWith<_LeaseCoOccupant> get copyWith => __$LeaseCoOccupantCopyWithImpl<_LeaseCoOccupant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaseCoOccupantToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaseCoOccupant&&(identical(other.id, id) || other.id == id)&&(identical(other.leaseId, leaseId) || other.leaseId == leaseId)&&(identical(other.movementId, movementId) || other.movementId == movementId)&&(identical(other.name, name) || other.name == name)&&(identical(other.relationship, relationship) || other.relationship == relationship)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,leaseId,movementId,name,relationship,phone,createdAt,updatedAt);
}

@override
String toString() {
    return 'LeaseCoOccupant(id: $id, leaseId: $leaseId, movementId: $movementId, name: $name, relationship: $relationship, phone: $phone, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$LeaseCoOccupantCopyWith<$Res> implements $LeaseCoOccupantCopyWith<$Res> {
  factory _$LeaseCoOccupantCopyWith(_LeaseCoOccupant value, $Res Function(_LeaseCoOccupant) _then) = __$LeaseCoOccupantCopyWithImpl;
@override @useResult
$Res call({
 String? id,@JsonKey(name: 'lease_id') String? leaseId,@JsonKey(name: 'movement_id') String? movementId, String name, String? relationship, String? phone,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$LeaseCoOccupantCopyWithImpl<$Res>
    implements _$LeaseCoOccupantCopyWith<$Res> {
  __$LeaseCoOccupantCopyWithImpl(this._self, this._then);

  final _LeaseCoOccupant _self;
  final $Res Function(_LeaseCoOccupant) _then;

/// Create a copy of LeaseCoOccupant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? leaseId = freezed,Object? movementId = freezed,Object? name = null,Object? relationship = freezed,Object? phone = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_LeaseCoOccupant(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,leaseId: freezed == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String?,movementId: freezed == movementId ? _self.movementId : movementId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,relationship: freezed == relationship ? _self.relationship : relationship // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
