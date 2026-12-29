// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lease_lifecycle_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaseLifecycleLog {

 String get id;@JsonKey(name: 'org_id') String get orgId;@JsonKey(name: 'lease_id') String get leaseId;@JsonKey(name: 'actor_id') String? get actorId; String get action; Map<String, dynamic> get details;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of LeaseLifecycleLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaseLifecycleLogCopyWith<LeaseLifecycleLog> get copyWith => _$LeaseLifecycleLogCopyWithImpl<LeaseLifecycleLog>(this as LeaseLifecycleLog, _$identity);

  /// Serializes this LeaseLifecycleLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaseLifecycleLog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaseLifecycleLog&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.leaseId, _this.leaseId) || other.leaseId == _this.leaseId)&&(identical(other.actorId, _this.actorId) || other.actorId == _this.actorId)&&(identical(other.action, _this.action) || other.action == _this.action)&&const DeepCollectionEquality().equals(other.details, _this.details)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaseLifecycleLog;
  return Object.hash(runtimeType,_this.id,_this.orgId,_this.leaseId,_this.actorId,_this.action,const DeepCollectionEquality().hash(_this.details),_this.createdAt);
}

@override
String toString() {
  final _this = this as LeaseLifecycleLog;
  return 'LeaseLifecycleLog(id: ${_this.id}, orgId: ${_this.orgId}, leaseId: ${_this.leaseId}, actorId: ${_this.actorId}, action: ${_this.action}, details: ${_this.details}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $LeaseLifecycleLogCopyWith<$Res>  {
  factory $LeaseLifecycleLogCopyWith(LeaseLifecycleLog value, $Res Function(LeaseLifecycleLog) _then) = _$LeaseLifecycleLogCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'org_id') String orgId,@JsonKey(name: 'lease_id') String leaseId,@JsonKey(name: 'actor_id') String? actorId, String action, Map<String, dynamic> details,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$LeaseLifecycleLogCopyWithImpl<$Res>
    implements $LeaseLifecycleLogCopyWith<$Res> {
  _$LeaseLifecycleLogCopyWithImpl(this._self, this._then);

  final LeaseLifecycleLog _self;
  final $Res Function(LeaseLifecycleLog) _then;

/// Create a copy of LeaseLifecycleLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orgId = null,Object? leaseId = null,Object? actorId = freezed,Object? action = null,Object? details = null,Object? createdAt = null,}) {
  return _then(LeaseLifecycleLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as String,leaseId: null == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String,actorId: freezed == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaseLifecycleLog].
extension LeaseLifecycleLogPatterns on LeaseLifecycleLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaseLifecycleLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaseLifecycleLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaseLifecycleLog value)  $default,){
final _that = this;
switch (_that) {
case _LeaseLifecycleLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaseLifecycleLog value)?  $default,){
final _that = this;
switch (_that) {
case _LeaseLifecycleLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'org_id')  String orgId, @JsonKey(name: 'lease_id')  String leaseId, @JsonKey(name: 'actor_id')  String? actorId,  String action,  Map<String, dynamic> details, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaseLifecycleLog() when $default != null:
return $default(_that.id,_that.orgId,_that.leaseId,_that.actorId,_that.action,_that.details,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'org_id')  String orgId, @JsonKey(name: 'lease_id')  String leaseId, @JsonKey(name: 'actor_id')  String? actorId,  String action,  Map<String, dynamic> details, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _LeaseLifecycleLog():
return $default(_that.id,_that.orgId,_that.leaseId,_that.actorId,_that.action,_that.details,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'org_id')  String orgId, @JsonKey(name: 'lease_id')  String leaseId, @JsonKey(name: 'actor_id')  String? actorId,  String action,  Map<String, dynamic> details, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _LeaseLifecycleLog() when $default != null:
return $default(_that.id,_that.orgId,_that.leaseId,_that.actorId,_that.action,_that.details,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaseLifecycleLog implements LeaseLifecycleLog {
  const _LeaseLifecycleLog({required this.id, @JsonKey(name: 'org_id') required this.orgId, @JsonKey(name: 'lease_id') required this.leaseId, @JsonKey(name: 'actor_id') this.actorId, required this.action,  Map<String, dynamic> details = const {}, @JsonKey(name: 'created_at') required this.createdAt}): _details = details;
  factory _LeaseLifecycleLog.fromJson(Map<String, dynamic> json) => _$LeaseLifecycleLogFromJson(json);

@override final  String id;
@override@JsonKey(name: 'org_id') final  String orgId;
@override@JsonKey(name: 'lease_id') final  String leaseId;
@override@JsonKey(name: 'actor_id') final  String? actorId;
@override final  String action;
 final  Map<String, dynamic> _details;
@override@JsonKey() Map<String, dynamic> get details {
  if (_details is EqualUnmodifiableMapView) return _details;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_details);
}

@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of LeaseLifecycleLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaseLifecycleLogCopyWith<_LeaseLifecycleLog> get copyWith => __$LeaseLifecycleLogCopyWithImpl<_LeaseLifecycleLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaseLifecycleLogToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaseLifecycleLog&&(identical(other.id, id) || other.id == id)&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.leaseId, leaseId) || other.leaseId == leaseId)&&(identical(other.actorId, actorId) || other.actorId == actorId)&&(identical(other.action, action) || other.action == action)&&const DeepCollectionEquality().equals(other.details, _details)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,orgId,leaseId,actorId,action,const DeepCollectionEquality().hash(_details),createdAt);
}

@override
String toString() {
    return 'LeaseLifecycleLog(id: $id, orgId: $orgId, leaseId: $leaseId, actorId: $actorId, action: $action, details: $details, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$LeaseLifecycleLogCopyWith<$Res> implements $LeaseLifecycleLogCopyWith<$Res> {
  factory _$LeaseLifecycleLogCopyWith(_LeaseLifecycleLog value, $Res Function(_LeaseLifecycleLog) _then) = __$LeaseLifecycleLogCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'org_id') String orgId,@JsonKey(name: 'lease_id') String leaseId,@JsonKey(name: 'actor_id') String? actorId, String action, Map<String, dynamic> details,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$LeaseLifecycleLogCopyWithImpl<$Res>
    implements _$LeaseLifecycleLogCopyWith<$Res> {
  __$LeaseLifecycleLogCopyWithImpl(this._self, this._then);

  final _LeaseLifecycleLog _self;
  final $Res Function(_LeaseLifecycleLog) _then;

/// Create a copy of LeaseLifecycleLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orgId = null,Object? leaseId = null,Object? actorId = freezed,Object? action = null,Object? details = null,Object? createdAt = null,}) {
  return _then(_LeaseLifecycleLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as String,leaseId: null == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String,actorId: freezed == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,details: null == details ? _self._details : details // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
