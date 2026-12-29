// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_visitor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateVisitor {

@JsonKey(name: 'org_id') String get orgId; String get name; String? get phone; String get status;@JsonKey(name: 'visit_start_at') DateTime? get visitStartAt;@JsonKey(name: 'visit_end_at') DateTime? get visitEndAt;@JsonKey(name: 'checked_in_at') DateTime? get checkedInAt;@JsonKey(name: 'checked_out_at') DateTime? get checkedOutAt;@JsonKey(name: 'visit_type') String get visitType; String? get purpose;@JsonKey(name: 'unit_id') String? get unitId;@JsonKey(name: 'resident_id') String? get residentId;@JsonKey(name: 'lease_id') String? get leaseId;@JsonKey(name: 'parking_required') bool get parkingRequired;@JsonKey(name: 'created_by') String get createdBy;
/// Create a copy of CreateVisitor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateVisitorCopyWith<CreateVisitor> get copyWith => _$CreateVisitorCopyWithImpl<CreateVisitor>(this as CreateVisitor, _$identity);

  /// Serializes this CreateVisitor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateVisitor;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateVisitor&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.visitStartAt, _this.visitStartAt) || other.visitStartAt == _this.visitStartAt)&&(identical(other.visitEndAt, _this.visitEndAt) || other.visitEndAt == _this.visitEndAt)&&(identical(other.checkedInAt, _this.checkedInAt) || other.checkedInAt == _this.checkedInAt)&&(identical(other.checkedOutAt, _this.checkedOutAt) || other.checkedOutAt == _this.checkedOutAt)&&(identical(other.visitType, _this.visitType) || other.visitType == _this.visitType)&&(identical(other.purpose, _this.purpose) || other.purpose == _this.purpose)&&(identical(other.unitId, _this.unitId) || other.unitId == _this.unitId)&&(identical(other.residentId, _this.residentId) || other.residentId == _this.residentId)&&(identical(other.leaseId, _this.leaseId) || other.leaseId == _this.leaseId)&&(identical(other.parkingRequired, _this.parkingRequired) || other.parkingRequired == _this.parkingRequired)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateVisitor;
  return Object.hash(runtimeType,_this.orgId,_this.name,_this.phone,_this.status,_this.visitStartAt,_this.visitEndAt,_this.checkedInAt,_this.checkedOutAt,_this.visitType,_this.purpose,_this.unitId,_this.residentId,_this.leaseId,_this.parkingRequired,_this.createdBy);
}

@override
String toString() {
  final _this = this as CreateVisitor;
  return 'CreateVisitor(orgId: ${_this.orgId}, name: ${_this.name}, phone: ${_this.phone}, status: ${_this.status}, visitStartAt: ${_this.visitStartAt}, visitEndAt: ${_this.visitEndAt}, checkedInAt: ${_this.checkedInAt}, checkedOutAt: ${_this.checkedOutAt}, visitType: ${_this.visitType}, purpose: ${_this.purpose}, unitId: ${_this.unitId}, residentId: ${_this.residentId}, leaseId: ${_this.leaseId}, parkingRequired: ${_this.parkingRequired}, createdBy: ${_this.createdBy})';
}


}

/// @nodoc
abstract mixin class $CreateVisitorCopyWith<$Res>  {
  factory $CreateVisitorCopyWith(CreateVisitor value, $Res Function(CreateVisitor) _then) = _$CreateVisitorCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'org_id') String orgId, String name, String? phone, String status,@JsonKey(name: 'visit_start_at') DateTime? visitStartAt,@JsonKey(name: 'visit_end_at') DateTime? visitEndAt,@JsonKey(name: 'checked_in_at') DateTime? checkedInAt,@JsonKey(name: 'checked_out_at') DateTime? checkedOutAt,@JsonKey(name: 'visit_type') String visitType, String? purpose,@JsonKey(name: 'unit_id') String? unitId,@JsonKey(name: 'resident_id') String? residentId,@JsonKey(name: 'lease_id') String? leaseId,@JsonKey(name: 'parking_required') bool parkingRequired,@JsonKey(name: 'created_by') String createdBy
});




}
/// @nodoc
class _$CreateVisitorCopyWithImpl<$Res>
    implements $CreateVisitorCopyWith<$Res> {
  _$CreateVisitorCopyWithImpl(this._self, this._then);

  final CreateVisitor _self;
  final $Res Function(CreateVisitor) _then;

/// Create a copy of CreateVisitor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orgId = null,Object? name = null,Object? phone = freezed,Object? status = null,Object? visitStartAt = freezed,Object? visitEndAt = freezed,Object? checkedInAt = freezed,Object? checkedOutAt = freezed,Object? visitType = null,Object? purpose = freezed,Object? unitId = freezed,Object? residentId = freezed,Object? leaseId = freezed,Object? parkingRequired = null,Object? createdBy = null,}) {
  return _then(CreateVisitor(
orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,visitStartAt: freezed == visitStartAt ? _self.visitStartAt : visitStartAt // ignore: cast_nullable_to_non_nullable
as DateTime?,visitEndAt: freezed == visitEndAt ? _self.visitEndAt : visitEndAt // ignore: cast_nullable_to_non_nullable
as DateTime?,checkedInAt: freezed == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as DateTime?,checkedOutAt: freezed == checkedOutAt ? _self.checkedOutAt : checkedOutAt // ignore: cast_nullable_to_non_nullable
as DateTime?,visitType: null == visitType ? _self.visitType : visitType // ignore: cast_nullable_to_non_nullable
as String,purpose: freezed == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as String?,unitId: freezed == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String?,residentId: freezed == residentId ? _self.residentId : residentId // ignore: cast_nullable_to_non_nullable
as String?,leaseId: freezed == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String?,parkingRequired: null == parkingRequired ? _self.parkingRequired : parkingRequired // ignore: cast_nullable_to_non_nullable
as bool,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateVisitor].
extension CreateVisitorPatterns on CreateVisitor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateVisitor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateVisitor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateVisitor value)  $default,){
final _that = this;
switch (_that) {
case _CreateVisitor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateVisitor value)?  $default,){
final _that = this;
switch (_that) {
case _CreateVisitor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'org_id')  String orgId,  String name,  String? phone,  String status, @JsonKey(name: 'visit_start_at')  DateTime? visitStartAt, @JsonKey(name: 'visit_end_at')  DateTime? visitEndAt, @JsonKey(name: 'checked_in_at')  DateTime? checkedInAt, @JsonKey(name: 'checked_out_at')  DateTime? checkedOutAt, @JsonKey(name: 'visit_type')  String visitType,  String? purpose, @JsonKey(name: 'unit_id')  String? unitId, @JsonKey(name: 'resident_id')  String? residentId, @JsonKey(name: 'lease_id')  String? leaseId, @JsonKey(name: 'parking_required')  bool parkingRequired, @JsonKey(name: 'created_by')  String createdBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateVisitor() when $default != null:
return $default(_that.orgId,_that.name,_that.phone,_that.status,_that.visitStartAt,_that.visitEndAt,_that.checkedInAt,_that.checkedOutAt,_that.visitType,_that.purpose,_that.unitId,_that.residentId,_that.leaseId,_that.parkingRequired,_that.createdBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'org_id')  String orgId,  String name,  String? phone,  String status, @JsonKey(name: 'visit_start_at')  DateTime? visitStartAt, @JsonKey(name: 'visit_end_at')  DateTime? visitEndAt, @JsonKey(name: 'checked_in_at')  DateTime? checkedInAt, @JsonKey(name: 'checked_out_at')  DateTime? checkedOutAt, @JsonKey(name: 'visit_type')  String visitType,  String? purpose, @JsonKey(name: 'unit_id')  String? unitId, @JsonKey(name: 'resident_id')  String? residentId, @JsonKey(name: 'lease_id')  String? leaseId, @JsonKey(name: 'parking_required')  bool parkingRequired, @JsonKey(name: 'created_by')  String createdBy)  $default,) {final _that = this;
switch (_that) {
case _CreateVisitor():
return $default(_that.orgId,_that.name,_that.phone,_that.status,_that.visitStartAt,_that.visitEndAt,_that.checkedInAt,_that.checkedOutAt,_that.visitType,_that.purpose,_that.unitId,_that.residentId,_that.leaseId,_that.parkingRequired,_that.createdBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'org_id')  String orgId,  String name,  String? phone,  String status, @JsonKey(name: 'visit_start_at')  DateTime? visitStartAt, @JsonKey(name: 'visit_end_at')  DateTime? visitEndAt, @JsonKey(name: 'checked_in_at')  DateTime? checkedInAt, @JsonKey(name: 'checked_out_at')  DateTime? checkedOutAt, @JsonKey(name: 'visit_type')  String visitType,  String? purpose, @JsonKey(name: 'unit_id')  String? unitId, @JsonKey(name: 'resident_id')  String? residentId, @JsonKey(name: 'lease_id')  String? leaseId, @JsonKey(name: 'parking_required')  bool parkingRequired, @JsonKey(name: 'created_by')  String createdBy)?  $default,) {final _that = this;
switch (_that) {
case _CreateVisitor() when $default != null:
return $default(_that.orgId,_that.name,_that.phone,_that.status,_that.visitStartAt,_that.visitEndAt,_that.checkedInAt,_that.checkedOutAt,_that.visitType,_that.purpose,_that.unitId,_that.residentId,_that.leaseId,_that.parkingRequired,_that.createdBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateVisitor implements CreateVisitor {
  const _CreateVisitor({@JsonKey(name: 'org_id') required this.orgId, required this.name, this.phone, required this.status, @JsonKey(name: 'visit_start_at') this.visitStartAt, @JsonKey(name: 'visit_end_at') this.visitEndAt, @JsonKey(name: 'checked_in_at') this.checkedInAt, @JsonKey(name: 'checked_out_at') this.checkedOutAt, @JsonKey(name: 'visit_type') required this.visitType, this.purpose, @JsonKey(name: 'unit_id') this.unitId, @JsonKey(name: 'resident_id') this.residentId, @JsonKey(name: 'lease_id') this.leaseId, @JsonKey(name: 'parking_required') this.parkingRequired = false, @JsonKey(name: 'created_by') required this.createdBy});
  factory _CreateVisitor.fromJson(Map<String, dynamic> json) => _$CreateVisitorFromJson(json);

@override@JsonKey(name: 'org_id') final  String orgId;
@override final  String name;
@override final  String? phone;
@override final  String status;
@override@JsonKey(name: 'visit_start_at') final  DateTime? visitStartAt;
@override@JsonKey(name: 'visit_end_at') final  DateTime? visitEndAt;
@override@JsonKey(name: 'checked_in_at') final  DateTime? checkedInAt;
@override@JsonKey(name: 'checked_out_at') final  DateTime? checkedOutAt;
@override@JsonKey(name: 'visit_type') final  String visitType;
@override final  String? purpose;
@override@JsonKey(name: 'unit_id') final  String? unitId;
@override@JsonKey(name: 'resident_id') final  String? residentId;
@override@JsonKey(name: 'lease_id') final  String? leaseId;
@override@JsonKey(name: 'parking_required') final  bool parkingRequired;
@override@JsonKey(name: 'created_by') final  String createdBy;

/// Create a copy of CreateVisitor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateVisitorCopyWith<_CreateVisitor> get copyWith => __$CreateVisitorCopyWithImpl<_CreateVisitor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateVisitorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateVisitor&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.status, status) || other.status == status)&&(identical(other.visitStartAt, visitStartAt) || other.visitStartAt == visitStartAt)&&(identical(other.visitEndAt, visitEndAt) || other.visitEndAt == visitEndAt)&&(identical(other.checkedInAt, checkedInAt) || other.checkedInAt == checkedInAt)&&(identical(other.checkedOutAt, checkedOutAt) || other.checkedOutAt == checkedOutAt)&&(identical(other.visitType, visitType) || other.visitType == visitType)&&(identical(other.purpose, purpose) || other.purpose == purpose)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.residentId, residentId) || other.residentId == residentId)&&(identical(other.leaseId, leaseId) || other.leaseId == leaseId)&&(identical(other.parkingRequired, parkingRequired) || other.parkingRequired == parkingRequired)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,orgId,name,phone,status,visitStartAt,visitEndAt,checkedInAt,checkedOutAt,visitType,purpose,unitId,residentId,leaseId,parkingRequired,createdBy);
}

@override
String toString() {
    return 'CreateVisitor(orgId: $orgId, name: $name, phone: $phone, status: $status, visitStartAt: $visitStartAt, visitEndAt: $visitEndAt, checkedInAt: $checkedInAt, checkedOutAt: $checkedOutAt, visitType: $visitType, purpose: $purpose, unitId: $unitId, residentId: $residentId, leaseId: $leaseId, parkingRequired: $parkingRequired, createdBy: $createdBy)';
}


}

/// @nodoc
abstract mixin class _$CreateVisitorCopyWith<$Res> implements $CreateVisitorCopyWith<$Res> {
  factory _$CreateVisitorCopyWith(_CreateVisitor value, $Res Function(_CreateVisitor) _then) = __$CreateVisitorCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'org_id') String orgId, String name, String? phone, String status,@JsonKey(name: 'visit_start_at') DateTime? visitStartAt,@JsonKey(name: 'visit_end_at') DateTime? visitEndAt,@JsonKey(name: 'checked_in_at') DateTime? checkedInAt,@JsonKey(name: 'checked_out_at') DateTime? checkedOutAt,@JsonKey(name: 'visit_type') String visitType, String? purpose,@JsonKey(name: 'unit_id') String? unitId,@JsonKey(name: 'resident_id') String? residentId,@JsonKey(name: 'lease_id') String? leaseId,@JsonKey(name: 'parking_required') bool parkingRequired,@JsonKey(name: 'created_by') String createdBy
});




}
/// @nodoc
class __$CreateVisitorCopyWithImpl<$Res>
    implements _$CreateVisitorCopyWith<$Res> {
  __$CreateVisitorCopyWithImpl(this._self, this._then);

  final _CreateVisitor _self;
  final $Res Function(_CreateVisitor) _then;

/// Create a copy of CreateVisitor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orgId = null,Object? name = null,Object? phone = freezed,Object? status = null,Object? visitStartAt = freezed,Object? visitEndAt = freezed,Object? checkedInAt = freezed,Object? checkedOutAt = freezed,Object? visitType = null,Object? purpose = freezed,Object? unitId = freezed,Object? residentId = freezed,Object? leaseId = freezed,Object? parkingRequired = null,Object? createdBy = null,}) {
  return _then(_CreateVisitor(
orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,visitStartAt: freezed == visitStartAt ? _self.visitStartAt : visitStartAt // ignore: cast_nullable_to_non_nullable
as DateTime?,visitEndAt: freezed == visitEndAt ? _self.visitEndAt : visitEndAt // ignore: cast_nullable_to_non_nullable
as DateTime?,checkedInAt: freezed == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as DateTime?,checkedOutAt: freezed == checkedOutAt ? _self.checkedOutAt : checkedOutAt // ignore: cast_nullable_to_non_nullable
as DateTime?,visitType: null == visitType ? _self.visitType : visitType // ignore: cast_nullable_to_non_nullable
as String,purpose: freezed == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as String?,unitId: freezed == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String?,residentId: freezed == residentId ? _self.residentId : residentId // ignore: cast_nullable_to_non_nullable
as String?,leaseId: freezed == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String?,parkingRequired: null == parkingRequired ? _self.parkingRequired : parkingRequired // ignore: cast_nullable_to_non_nullable
as bool,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
