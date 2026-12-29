// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unit_list_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnitListItem {

 String get id;@JsonKey(name: 'community_id') String get communityId; String get name; String get area; String? get description; UnitStatus? get status;@JsonKey(name: 'unit_type') String? get unitType;@JsonKey(name: 'resident_name') String? get residentName;@JsonKey(name: 'lease_id') String? get leaseId;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of UnitListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitListItemCopyWith<UnitListItem> get copyWith => _$UnitListItemCopyWithImpl<UnitListItem>(this as UnitListItem, _$identity);

  /// Serializes this UnitListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UnitListItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitListItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.communityId, _this.communityId) || other.communityId == _this.communityId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.area, _this.area) || other.area == _this.area)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.unitType, _this.unitType) || other.unitType == _this.unitType)&&(identical(other.residentName, _this.residentName) || other.residentName == _this.residentName)&&(identical(other.leaseId, _this.leaseId) || other.leaseId == _this.leaseId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnitListItem;
  return Object.hash(runtimeType,_this.id,_this.communityId,_this.name,_this.area,_this.description,_this.status,_this.unitType,_this.residentName,_this.leaseId,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as UnitListItem;
  return 'UnitListItem(id: ${_this.id}, communityId: ${_this.communityId}, name: ${_this.name}, area: ${_this.area}, description: ${_this.description}, status: ${_this.status}, unitType: ${_this.unitType}, residentName: ${_this.residentName}, leaseId: ${_this.leaseId}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $UnitListItemCopyWith<$Res>  {
  factory $UnitListItemCopyWith(UnitListItem value, $Res Function(UnitListItem) _then) = _$UnitListItemCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'community_id') String communityId, String name, String area, String? description, UnitStatus? status,@JsonKey(name: 'unit_type') String? unitType,@JsonKey(name: 'resident_name') String? residentName,@JsonKey(name: 'lease_id') String? leaseId,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$UnitListItemCopyWithImpl<$Res>
    implements $UnitListItemCopyWith<$Res> {
  _$UnitListItemCopyWithImpl(this._self, this._then);

  final UnitListItem _self;
  final $Res Function(UnitListItem) _then;

/// Create a copy of UnitListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? communityId = null,Object? name = null,Object? area = null,Object? description = freezed,Object? status = freezed,Object? unitType = freezed,Object? residentName = freezed,Object? leaseId = freezed,Object? createdAt = null,Object? updatedAt = freezed,}) {
  return _then(UnitListItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,communityId: null == communityId ? _self.communityId : communityId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UnitStatus?,unitType: freezed == unitType ? _self.unitType : unitType // ignore: cast_nullable_to_non_nullable
as String?,residentName: freezed == residentName ? _self.residentName : residentName // ignore: cast_nullable_to_non_nullable
as String?,leaseId: freezed == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [UnitListItem].
extension UnitListItemPatterns on UnitListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnitListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnitListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnitListItem value)  $default,){
final _that = this;
switch (_that) {
case _UnitListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnitListItem value)?  $default,){
final _that = this;
switch (_that) {
case _UnitListItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'community_id')  String communityId,  String name,  String area,  String? description,  UnitStatus? status, @JsonKey(name: 'unit_type')  String? unitType, @JsonKey(name: 'resident_name')  String? residentName, @JsonKey(name: 'lease_id')  String? leaseId, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnitListItem() when $default != null:
return $default(_that.id,_that.communityId,_that.name,_that.area,_that.description,_that.status,_that.unitType,_that.residentName,_that.leaseId,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'community_id')  String communityId,  String name,  String area,  String? description,  UnitStatus? status, @JsonKey(name: 'unit_type')  String? unitType, @JsonKey(name: 'resident_name')  String? residentName, @JsonKey(name: 'lease_id')  String? leaseId, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _UnitListItem():
return $default(_that.id,_that.communityId,_that.name,_that.area,_that.description,_that.status,_that.unitType,_that.residentName,_that.leaseId,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'community_id')  String communityId,  String name,  String area,  String? description,  UnitStatus? status, @JsonKey(name: 'unit_type')  String? unitType, @JsonKey(name: 'resident_name')  String? residentName, @JsonKey(name: 'lease_id')  String? leaseId, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _UnitListItem() when $default != null:
return $default(_that.id,_that.communityId,_that.name,_that.area,_that.description,_that.status,_that.unitType,_that.residentName,_that.leaseId,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnitListItem implements UnitListItem {
  const _UnitListItem({required this.id, @JsonKey(name: 'community_id') required this.communityId, required this.name, required this.area, required this.description, required this.status, @JsonKey(name: 'unit_type') this.unitType, @JsonKey(name: 'resident_name') this.residentName, @JsonKey(name: 'lease_id') this.leaseId, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _UnitListItem.fromJson(Map<String, dynamic> json) => _$UnitListItemFromJson(json);

@override final  String id;
@override@JsonKey(name: 'community_id') final  String communityId;
@override final  String name;
@override final  String area;
@override final  String? description;
@override final  UnitStatus? status;
@override@JsonKey(name: 'unit_type') final  String? unitType;
@override@JsonKey(name: 'resident_name') final  String? residentName;
@override@JsonKey(name: 'lease_id') final  String? leaseId;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of UnitListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitListItemCopyWith<_UnitListItem> get copyWith => __$UnitListItemCopyWithImpl<_UnitListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnitListItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnitListItem&&(identical(other.id, id) || other.id == id)&&(identical(other.communityId, communityId) || other.communityId == communityId)&&(identical(other.name, name) || other.name == name)&&(identical(other.area, area) || other.area == area)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.unitType, unitType) || other.unitType == unitType)&&(identical(other.residentName, residentName) || other.residentName == residentName)&&(identical(other.leaseId, leaseId) || other.leaseId == leaseId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,communityId,name,area,description,status,unitType,residentName,leaseId,createdAt,updatedAt);
}

@override
String toString() {
    return 'UnitListItem(id: $id, communityId: $communityId, name: $name, area: $area, description: $description, status: $status, unitType: $unitType, residentName: $residentName, leaseId: $leaseId, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UnitListItemCopyWith<$Res> implements $UnitListItemCopyWith<$Res> {
  factory _$UnitListItemCopyWith(_UnitListItem value, $Res Function(_UnitListItem) _then) = __$UnitListItemCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'community_id') String communityId, String name, String area, String? description, UnitStatus? status,@JsonKey(name: 'unit_type') String? unitType,@JsonKey(name: 'resident_name') String? residentName,@JsonKey(name: 'lease_id') String? leaseId,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$UnitListItemCopyWithImpl<$Res>
    implements _$UnitListItemCopyWith<$Res> {
  __$UnitListItemCopyWithImpl(this._self, this._then);

  final _UnitListItem _self;
  final $Res Function(_UnitListItem) _then;

/// Create a copy of UnitListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? communityId = null,Object? name = null,Object? area = null,Object? description = freezed,Object? status = freezed,Object? unitType = freezed,Object? residentName = freezed,Object? leaseId = freezed,Object? createdAt = null,Object? updatedAt = freezed,}) {
  return _then(_UnitListItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,communityId: null == communityId ? _self.communityId : communityId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UnitStatus?,unitType: freezed == unitType ? _self.unitType : unitType // ignore: cast_nullable_to_non_nullable
as String?,residentName: freezed == residentName ? _self.residentName : residentName // ignore: cast_nullable_to_non_nullable
as String?,leaseId: freezed == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
