// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Community {

 String? get id;@JsonKey(name: 'org_id') String? get orgId;@JsonKey(name: 'development_type') String? get developmentType;@JsonKey(name: 'community_type') String? get communityType; String? get name; String? get address; String? get description;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;@JsonKey(name: 'total_units') int? get totalUnits;@JsonKey(name: 'occupied_units') int? get occupiedUnits;@JsonKey(name: 'vacant_units') int? get vacantUnits;
/// Create a copy of Community
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityCopyWith<Community> get copyWith => _$CommunityCopyWithImpl<Community>(this as Community, _$identity);

  /// Serializes this Community to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Community;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Community&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.developmentType, _this.developmentType) || other.developmentType == _this.developmentType)&&(identical(other.communityType, _this.communityType) || other.communityType == _this.communityType)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.totalUnits, _this.totalUnits) || other.totalUnits == _this.totalUnits)&&(identical(other.occupiedUnits, _this.occupiedUnits) || other.occupiedUnits == _this.occupiedUnits)&&(identical(other.vacantUnits, _this.vacantUnits) || other.vacantUnits == _this.vacantUnits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Community;
  return Object.hash(runtimeType,_this.id,_this.orgId,_this.developmentType,_this.communityType,_this.name,_this.address,_this.description,_this.createdAt,_this.updatedAt,_this.deletedAt,_this.totalUnits,_this.occupiedUnits,_this.vacantUnits);
}

@override
String toString() {
  final _this = this as Community;
  return 'Community(id: ${_this.id}, orgId: ${_this.orgId}, developmentType: ${_this.developmentType}, communityType: ${_this.communityType}, name: ${_this.name}, address: ${_this.address}, description: ${_this.description}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, deletedAt: ${_this.deletedAt}, totalUnits: ${_this.totalUnits}, occupiedUnits: ${_this.occupiedUnits}, vacantUnits: ${_this.vacantUnits})';
}


}

/// @nodoc
abstract mixin class $CommunityCopyWith<$Res>  {
  factory $CommunityCopyWith(Community value, $Res Function(Community) _then) = _$CommunityCopyWithImpl;
@useResult
$Res call({
 String? id,@JsonKey(name: 'org_id') String? orgId,@JsonKey(name: 'development_type') String? developmentType,@JsonKey(name: 'community_type') String? communityType, String? name, String? address, String? description,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'total_units') int? totalUnits,@JsonKey(name: 'occupied_units') int? occupiedUnits,@JsonKey(name: 'vacant_units') int? vacantUnits
});




}
/// @nodoc
class _$CommunityCopyWithImpl<$Res>
    implements $CommunityCopyWith<$Res> {
  _$CommunityCopyWithImpl(this._self, this._then);

  final Community _self;
  final $Res Function(Community) _then;

/// Create a copy of Community
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? orgId = freezed,Object? developmentType = freezed,Object? communityType = freezed,Object? name = freezed,Object? address = freezed,Object? description = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? deletedAt = freezed,Object? totalUnits = freezed,Object? occupiedUnits = freezed,Object? vacantUnits = freezed,}) {
  return _then(Community(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,orgId: freezed == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as String?,developmentType: freezed == developmentType ? _self.developmentType : developmentType // ignore: cast_nullable_to_non_nullable
as String?,communityType: freezed == communityType ? _self.communityType : communityType // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,totalUnits: freezed == totalUnits ? _self.totalUnits : totalUnits // ignore: cast_nullable_to_non_nullable
as int?,occupiedUnits: freezed == occupiedUnits ? _self.occupiedUnits : occupiedUnits // ignore: cast_nullable_to_non_nullable
as int?,vacantUnits: freezed == vacantUnits ? _self.vacantUnits : vacantUnits // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Community].
extension CommunityPatterns on Community {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Community value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Community() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Community value)  $default,){
final _that = this;
switch (_that) {
case _Community():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Community value)?  $default,){
final _that = this;
switch (_that) {
case _Community() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id, @JsonKey(name: 'org_id')  String? orgId, @JsonKey(name: 'development_type')  String? developmentType, @JsonKey(name: 'community_type')  String? communityType,  String? name,  String? address,  String? description, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'total_units')  int? totalUnits, @JsonKey(name: 'occupied_units')  int? occupiedUnits, @JsonKey(name: 'vacant_units')  int? vacantUnits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Community() when $default != null:
return $default(_that.id,_that.orgId,_that.developmentType,_that.communityType,_that.name,_that.address,_that.description,_that.createdAt,_that.updatedAt,_that.deletedAt,_that.totalUnits,_that.occupiedUnits,_that.vacantUnits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id, @JsonKey(name: 'org_id')  String? orgId, @JsonKey(name: 'development_type')  String? developmentType, @JsonKey(name: 'community_type')  String? communityType,  String? name,  String? address,  String? description, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'total_units')  int? totalUnits, @JsonKey(name: 'occupied_units')  int? occupiedUnits, @JsonKey(name: 'vacant_units')  int? vacantUnits)  $default,) {final _that = this;
switch (_that) {
case _Community():
return $default(_that.id,_that.orgId,_that.developmentType,_that.communityType,_that.name,_that.address,_that.description,_that.createdAt,_that.updatedAt,_that.deletedAt,_that.totalUnits,_that.occupiedUnits,_that.vacantUnits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id, @JsonKey(name: 'org_id')  String? orgId, @JsonKey(name: 'development_type')  String? developmentType, @JsonKey(name: 'community_type')  String? communityType,  String? name,  String? address,  String? description, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'total_units')  int? totalUnits, @JsonKey(name: 'occupied_units')  int? occupiedUnits, @JsonKey(name: 'vacant_units')  int? vacantUnits)?  $default,) {final _that = this;
switch (_that) {
case _Community() when $default != null:
return $default(_that.id,_that.orgId,_that.developmentType,_that.communityType,_that.name,_that.address,_that.description,_that.createdAt,_that.updatedAt,_that.deletedAt,_that.totalUnits,_that.occupiedUnits,_that.vacantUnits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Community implements Community {
  const _Community({this.id, @JsonKey(name: 'org_id') this.orgId, @JsonKey(name: 'development_type') this.developmentType, @JsonKey(name: 'community_type') this.communityType, this.name, this.address, this.description, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt, @JsonKey(name: 'deleted_at') this.deletedAt, @JsonKey(name: 'total_units') this.totalUnits = 0, @JsonKey(name: 'occupied_units') this.occupiedUnits = 0, @JsonKey(name: 'vacant_units') this.vacantUnits = 0});
  factory _Community.fromJson(Map<String, dynamic> json) => _$CommunityFromJson(json);

@override final  String? id;
@override@JsonKey(name: 'org_id') final  String? orgId;
@override@JsonKey(name: 'development_type') final  String? developmentType;
@override@JsonKey(name: 'community_type') final  String? communityType;
@override final  String? name;
@override final  String? address;
@override final  String? description;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;
@override@JsonKey(name: 'total_units') final  int? totalUnits;
@override@JsonKey(name: 'occupied_units') final  int? occupiedUnits;
@override@JsonKey(name: 'vacant_units') final  int? vacantUnits;

/// Create a copy of Community
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityCopyWith<_Community> get copyWith => __$CommunityCopyWithImpl<_Community>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Community&&(identical(other.id, id) || other.id == id)&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.developmentType, developmentType) || other.developmentType == developmentType)&&(identical(other.communityType, communityType) || other.communityType == communityType)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.totalUnits, totalUnits) || other.totalUnits == totalUnits)&&(identical(other.occupiedUnits, occupiedUnits) || other.occupiedUnits == occupiedUnits)&&(identical(other.vacantUnits, vacantUnits) || other.vacantUnits == vacantUnits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,orgId,developmentType,communityType,name,address,description,createdAt,updatedAt,deletedAt,totalUnits,occupiedUnits,vacantUnits);
}

@override
String toString() {
    return 'Community(id: $id, orgId: $orgId, developmentType: $developmentType, communityType: $communityType, name: $name, address: $address, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt, totalUnits: $totalUnits, occupiedUnits: $occupiedUnits, vacantUnits: $vacantUnits)';
}


}

/// @nodoc
abstract mixin class _$CommunityCopyWith<$Res> implements $CommunityCopyWith<$Res> {
  factory _$CommunityCopyWith(_Community value, $Res Function(_Community) _then) = __$CommunityCopyWithImpl;
@override @useResult
$Res call({
 String? id,@JsonKey(name: 'org_id') String? orgId,@JsonKey(name: 'development_type') String? developmentType,@JsonKey(name: 'community_type') String? communityType, String? name, String? address, String? description,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'total_units') int? totalUnits,@JsonKey(name: 'occupied_units') int? occupiedUnits,@JsonKey(name: 'vacant_units') int? vacantUnits
});




}
/// @nodoc
class __$CommunityCopyWithImpl<$Res>
    implements _$CommunityCopyWith<$Res> {
  __$CommunityCopyWithImpl(this._self, this._then);

  final _Community _self;
  final $Res Function(_Community) _then;

/// Create a copy of Community
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? orgId = freezed,Object? developmentType = freezed,Object? communityType = freezed,Object? name = freezed,Object? address = freezed,Object? description = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? deletedAt = freezed,Object? totalUnits = freezed,Object? occupiedUnits = freezed,Object? vacantUnits = freezed,}) {
  return _then(_Community(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,orgId: freezed == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as String?,developmentType: freezed == developmentType ? _self.developmentType : developmentType // ignore: cast_nullable_to_non_nullable
as String?,communityType: freezed == communityType ? _self.communityType : communityType // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,totalUnits: freezed == totalUnits ? _self.totalUnits : totalUnits // ignore: cast_nullable_to_non_nullable
as int?,occupiedUnits: freezed == occupiedUnits ? _self.occupiedUnits : occupiedUnits // ignore: cast_nullable_to_non_nullable
as int?,vacantUnits: freezed == vacantUnits ? _self.vacantUnits : vacantUnits // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
