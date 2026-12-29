// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lease_move_out.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaseMoveOut {

 String get id;@JsonKey(name: 'org_id') String get orgId;@JsonKey(name: 'lease_id') String get leaseId;@JsonKey(name: 'unit_id') String get unitId;@JsonKey(name: 'resident_id') String get residentId;@JsonKey(name: 'renewal_id') String? get renewalId; LeaseMoveOutStatus get status;@JsonKey(name: 'decision_recorded_at') DateTime get decisionRecordedAt; String? get reason;@JsonKey(name: 'initiated_by') String? get initiatedBy;@JsonKey(name: 'inspection_date') DateTime? get inspectionDate;@JsonKey(name: 'inspector_name') String? get inspectorName;@JsonKey(name: 'inspector_id') String? get inspectorId;@JsonKey(name: 'damage_found') bool get damageFound;@JsonKey(name: 'damage_description') String? get damageDescription;@JsonKey(name: 'all_keys_and_access_items_returned') bool get allKeysAndAccessItemsReturned;@JsonKey(name: 'inspection_notes') String? get inspectionNotes;@JsonKey(name: 'inspection_report_path') String? get inspectionReportPath;@JsonKey(name: 'inspection_photo_paths') List<String> get inspectionPhotoPaths;@JsonKey(name: 'inspection_completed_at') DateTime? get inspectionCompletedAt;@JsonKey(name: 'security_deposit_amount') double get securityDepositAmount;@JsonKey(name: 'deductions_amount') double get deductionsAmount;@JsonKey(name: 'deductions_notes') String? get deductionsNotes;@JsonKey(name: 'outstanding_dues_amount') double get outstandingDuesAmount;@JsonKey(name: 'refundable_amount') double get refundableAmount;@JsonKey(name: 'refund_approved_by') String? get refundApprovedBy;@JsonKey(name: 'refund_approved_at') DateTime? get refundApprovedAt;@JsonKey(name: 'refund_status') DepositRefundStatus get refundStatus;@JsonKey(name: 'refund_reference') String? get refundReference;@JsonKey(name: 'refund_processed_at') DateTime? get refundProcessedAt;@JsonKey(name: 'closed_at') DateTime? get closedAt;@JsonKey(name: 'closed_by') String? get closedBy;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of LeaseMoveOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaseMoveOutCopyWith<LeaseMoveOut> get copyWith => _$LeaseMoveOutCopyWithImpl<LeaseMoveOut>(this as LeaseMoveOut, _$identity);

  /// Serializes this LeaseMoveOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaseMoveOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaseMoveOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.leaseId, _this.leaseId) || other.leaseId == _this.leaseId)&&(identical(other.unitId, _this.unitId) || other.unitId == _this.unitId)&&(identical(other.residentId, _this.residentId) || other.residentId == _this.residentId)&&(identical(other.renewalId, _this.renewalId) || other.renewalId == _this.renewalId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.decisionRecordedAt, _this.decisionRecordedAt) || other.decisionRecordedAt == _this.decisionRecordedAt)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.initiatedBy, _this.initiatedBy) || other.initiatedBy == _this.initiatedBy)&&(identical(other.inspectionDate, _this.inspectionDate) || other.inspectionDate == _this.inspectionDate)&&(identical(other.inspectorName, _this.inspectorName) || other.inspectorName == _this.inspectorName)&&(identical(other.inspectorId, _this.inspectorId) || other.inspectorId == _this.inspectorId)&&(identical(other.damageFound, _this.damageFound) || other.damageFound == _this.damageFound)&&(identical(other.damageDescription, _this.damageDescription) || other.damageDescription == _this.damageDescription)&&(identical(other.allKeysAndAccessItemsReturned, _this.allKeysAndAccessItemsReturned) || other.allKeysAndAccessItemsReturned == _this.allKeysAndAccessItemsReturned)&&(identical(other.inspectionNotes, _this.inspectionNotes) || other.inspectionNotes == _this.inspectionNotes)&&(identical(other.inspectionReportPath, _this.inspectionReportPath) || other.inspectionReportPath == _this.inspectionReportPath)&&const DeepCollectionEquality().equals(other.inspectionPhotoPaths, _this.inspectionPhotoPaths)&&(identical(other.inspectionCompletedAt, _this.inspectionCompletedAt) || other.inspectionCompletedAt == _this.inspectionCompletedAt)&&(identical(other.securityDepositAmount, _this.securityDepositAmount) || other.securityDepositAmount == _this.securityDepositAmount)&&(identical(other.deductionsAmount, _this.deductionsAmount) || other.deductionsAmount == _this.deductionsAmount)&&(identical(other.deductionsNotes, _this.deductionsNotes) || other.deductionsNotes == _this.deductionsNotes)&&(identical(other.outstandingDuesAmount, _this.outstandingDuesAmount) || other.outstandingDuesAmount == _this.outstandingDuesAmount)&&(identical(other.refundableAmount, _this.refundableAmount) || other.refundableAmount == _this.refundableAmount)&&(identical(other.refundApprovedBy, _this.refundApprovedBy) || other.refundApprovedBy == _this.refundApprovedBy)&&(identical(other.refundApprovedAt, _this.refundApprovedAt) || other.refundApprovedAt == _this.refundApprovedAt)&&(identical(other.refundStatus, _this.refundStatus) || other.refundStatus == _this.refundStatus)&&(identical(other.refundReference, _this.refundReference) || other.refundReference == _this.refundReference)&&(identical(other.refundProcessedAt, _this.refundProcessedAt) || other.refundProcessedAt == _this.refundProcessedAt)&&(identical(other.closedAt, _this.closedAt) || other.closedAt == _this.closedAt)&&(identical(other.closedBy, _this.closedBy) || other.closedBy == _this.closedBy)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaseMoveOut;
  return Object.hashAll([runtimeType,_this.id,_this.orgId,_this.leaseId,_this.unitId,_this.residentId,_this.renewalId,_this.status,_this.decisionRecordedAt,_this.reason,_this.initiatedBy,_this.inspectionDate,_this.inspectorName,_this.inspectorId,_this.damageFound,_this.damageDescription,_this.allKeysAndAccessItemsReturned,_this.inspectionNotes,_this.inspectionReportPath,const DeepCollectionEquality().hash(_this.inspectionPhotoPaths),_this.inspectionCompletedAt,_this.securityDepositAmount,_this.deductionsAmount,_this.deductionsNotes,_this.outstandingDuesAmount,_this.refundableAmount,_this.refundApprovedBy,_this.refundApprovedAt,_this.refundStatus,_this.refundReference,_this.refundProcessedAt,_this.closedAt,_this.closedBy,_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as LeaseMoveOut;
  return 'LeaseMoveOut(id: ${_this.id}, orgId: ${_this.orgId}, leaseId: ${_this.leaseId}, unitId: ${_this.unitId}, residentId: ${_this.residentId}, renewalId: ${_this.renewalId}, status: ${_this.status}, decisionRecordedAt: ${_this.decisionRecordedAt}, reason: ${_this.reason}, initiatedBy: ${_this.initiatedBy}, inspectionDate: ${_this.inspectionDate}, inspectorName: ${_this.inspectorName}, inspectorId: ${_this.inspectorId}, damageFound: ${_this.damageFound}, damageDescription: ${_this.damageDescription}, allKeysAndAccessItemsReturned: ${_this.allKeysAndAccessItemsReturned}, inspectionNotes: ${_this.inspectionNotes}, inspectionReportPath: ${_this.inspectionReportPath}, inspectionPhotoPaths: ${_this.inspectionPhotoPaths}, inspectionCompletedAt: ${_this.inspectionCompletedAt}, securityDepositAmount: ${_this.securityDepositAmount}, deductionsAmount: ${_this.deductionsAmount}, deductionsNotes: ${_this.deductionsNotes}, outstandingDuesAmount: ${_this.outstandingDuesAmount}, refundableAmount: ${_this.refundableAmount}, refundApprovedBy: ${_this.refundApprovedBy}, refundApprovedAt: ${_this.refundApprovedAt}, refundStatus: ${_this.refundStatus}, refundReference: ${_this.refundReference}, refundProcessedAt: ${_this.refundProcessedAt}, closedAt: ${_this.closedAt}, closedBy: ${_this.closedBy}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $LeaseMoveOutCopyWith<$Res>  {
  factory $LeaseMoveOutCopyWith(LeaseMoveOut value, $Res Function(LeaseMoveOut) _then) = _$LeaseMoveOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'org_id') String orgId,@JsonKey(name: 'lease_id') String leaseId,@JsonKey(name: 'unit_id') String unitId,@JsonKey(name: 'resident_id') String residentId,@JsonKey(name: 'renewal_id') String? renewalId, LeaseMoveOutStatus status,@JsonKey(name: 'decision_recorded_at') DateTime decisionRecordedAt, String? reason,@JsonKey(name: 'initiated_by') String? initiatedBy,@JsonKey(name: 'inspection_date') DateTime? inspectionDate,@JsonKey(name: 'inspector_name') String? inspectorName,@JsonKey(name: 'inspector_id') String? inspectorId,@JsonKey(name: 'damage_found') bool damageFound,@JsonKey(name: 'damage_description') String? damageDescription,@JsonKey(name: 'all_keys_and_access_items_returned') bool allKeysAndAccessItemsReturned,@JsonKey(name: 'inspection_notes') String? inspectionNotes,@JsonKey(name: 'inspection_report_path') String? inspectionReportPath,@JsonKey(name: 'inspection_photo_paths') List<String> inspectionPhotoPaths,@JsonKey(name: 'inspection_completed_at') DateTime? inspectionCompletedAt,@JsonKey(name: 'security_deposit_amount') double securityDepositAmount,@JsonKey(name: 'deductions_amount') double deductionsAmount,@JsonKey(name: 'deductions_notes') String? deductionsNotes,@JsonKey(name: 'outstanding_dues_amount') double outstandingDuesAmount,@JsonKey(name: 'refundable_amount') double refundableAmount,@JsonKey(name: 'refund_approved_by') String? refundApprovedBy,@JsonKey(name: 'refund_approved_at') DateTime? refundApprovedAt,@JsonKey(name: 'refund_status') DepositRefundStatus refundStatus,@JsonKey(name: 'refund_reference') String? refundReference,@JsonKey(name: 'refund_processed_at') DateTime? refundProcessedAt,@JsonKey(name: 'closed_at') DateTime? closedAt,@JsonKey(name: 'closed_by') String? closedBy,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class _$LeaseMoveOutCopyWithImpl<$Res>
    implements $LeaseMoveOutCopyWith<$Res> {
  _$LeaseMoveOutCopyWithImpl(this._self, this._then);

  final LeaseMoveOut _self;
  final $Res Function(LeaseMoveOut) _then;

/// Create a copy of LeaseMoveOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orgId = null,Object? leaseId = null,Object? unitId = null,Object? residentId = null,Object? renewalId = freezed,Object? status = null,Object? decisionRecordedAt = null,Object? reason = freezed,Object? initiatedBy = freezed,Object? inspectionDate = freezed,Object? inspectorName = freezed,Object? inspectorId = freezed,Object? damageFound = null,Object? damageDescription = freezed,Object? allKeysAndAccessItemsReturned = null,Object? inspectionNotes = freezed,Object? inspectionReportPath = freezed,Object? inspectionPhotoPaths = null,Object? inspectionCompletedAt = freezed,Object? securityDepositAmount = null,Object? deductionsAmount = null,Object? deductionsNotes = freezed,Object? outstandingDuesAmount = null,Object? refundableAmount = null,Object? refundApprovedBy = freezed,Object? refundApprovedAt = freezed,Object? refundStatus = null,Object? refundReference = freezed,Object? refundProcessedAt = freezed,Object? closedAt = freezed,Object? closedBy = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(LeaseMoveOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as String,leaseId: null == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,residentId: null == residentId ? _self.residentId : residentId // ignore: cast_nullable_to_non_nullable
as String,renewalId: freezed == renewalId ? _self.renewalId : renewalId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeaseMoveOutStatus,decisionRecordedAt: null == decisionRecordedAt ? _self.decisionRecordedAt : decisionRecordedAt // ignore: cast_nullable_to_non_nullable
as DateTime,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,initiatedBy: freezed == initiatedBy ? _self.initiatedBy : initiatedBy // ignore: cast_nullable_to_non_nullable
as String?,inspectionDate: freezed == inspectionDate ? _self.inspectionDate : inspectionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,inspectorName: freezed == inspectorName ? _self.inspectorName : inspectorName // ignore: cast_nullable_to_non_nullable
as String?,inspectorId: freezed == inspectorId ? _self.inspectorId : inspectorId // ignore: cast_nullable_to_non_nullable
as String?,damageFound: null == damageFound ? _self.damageFound : damageFound // ignore: cast_nullable_to_non_nullable
as bool,damageDescription: freezed == damageDescription ? _self.damageDescription : damageDescription // ignore: cast_nullable_to_non_nullable
as String?,allKeysAndAccessItemsReturned: null == allKeysAndAccessItemsReturned ? _self.allKeysAndAccessItemsReturned : allKeysAndAccessItemsReturned // ignore: cast_nullable_to_non_nullable
as bool,inspectionNotes: freezed == inspectionNotes ? _self.inspectionNotes : inspectionNotes // ignore: cast_nullable_to_non_nullable
as String?,inspectionReportPath: freezed == inspectionReportPath ? _self.inspectionReportPath : inspectionReportPath // ignore: cast_nullable_to_non_nullable
as String?,inspectionPhotoPaths: null == inspectionPhotoPaths ? _self.inspectionPhotoPaths : inspectionPhotoPaths // ignore: cast_nullable_to_non_nullable
as List<String>,inspectionCompletedAt: freezed == inspectionCompletedAt ? _self.inspectionCompletedAt : inspectionCompletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,securityDepositAmount: null == securityDepositAmount ? _self.securityDepositAmount : securityDepositAmount // ignore: cast_nullable_to_non_nullable
as double,deductionsAmount: null == deductionsAmount ? _self.deductionsAmount : deductionsAmount // ignore: cast_nullable_to_non_nullable
as double,deductionsNotes: freezed == deductionsNotes ? _self.deductionsNotes : deductionsNotes // ignore: cast_nullable_to_non_nullable
as String?,outstandingDuesAmount: null == outstandingDuesAmount ? _self.outstandingDuesAmount : outstandingDuesAmount // ignore: cast_nullable_to_non_nullable
as double,refundableAmount: null == refundableAmount ? _self.refundableAmount : refundableAmount // ignore: cast_nullable_to_non_nullable
as double,refundApprovedBy: freezed == refundApprovedBy ? _self.refundApprovedBy : refundApprovedBy // ignore: cast_nullable_to_non_nullable
as String?,refundApprovedAt: freezed == refundApprovedAt ? _self.refundApprovedAt : refundApprovedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,refundStatus: null == refundStatus ? _self.refundStatus : refundStatus // ignore: cast_nullable_to_non_nullable
as DepositRefundStatus,refundReference: freezed == refundReference ? _self.refundReference : refundReference // ignore: cast_nullable_to_non_nullable
as String?,refundProcessedAt: freezed == refundProcessedAt ? _self.refundProcessedAt : refundProcessedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,closedBy: freezed == closedBy ? _self.closedBy : closedBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaseMoveOut].
extension LeaseMoveOutPatterns on LeaseMoveOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaseMoveOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaseMoveOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaseMoveOut value)  $default,){
final _that = this;
switch (_that) {
case _LeaseMoveOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaseMoveOut value)?  $default,){
final _that = this;
switch (_that) {
case _LeaseMoveOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'org_id')  String orgId, @JsonKey(name: 'lease_id')  String leaseId, @JsonKey(name: 'unit_id')  String unitId, @JsonKey(name: 'resident_id')  String residentId, @JsonKey(name: 'renewal_id')  String? renewalId,  LeaseMoveOutStatus status, @JsonKey(name: 'decision_recorded_at')  DateTime decisionRecordedAt,  String? reason, @JsonKey(name: 'initiated_by')  String? initiatedBy, @JsonKey(name: 'inspection_date')  DateTime? inspectionDate, @JsonKey(name: 'inspector_name')  String? inspectorName, @JsonKey(name: 'inspector_id')  String? inspectorId, @JsonKey(name: 'damage_found')  bool damageFound, @JsonKey(name: 'damage_description')  String? damageDescription, @JsonKey(name: 'all_keys_and_access_items_returned')  bool allKeysAndAccessItemsReturned, @JsonKey(name: 'inspection_notes')  String? inspectionNotes, @JsonKey(name: 'inspection_report_path')  String? inspectionReportPath, @JsonKey(name: 'inspection_photo_paths')  List<String> inspectionPhotoPaths, @JsonKey(name: 'inspection_completed_at')  DateTime? inspectionCompletedAt, @JsonKey(name: 'security_deposit_amount')  double securityDepositAmount, @JsonKey(name: 'deductions_amount')  double deductionsAmount, @JsonKey(name: 'deductions_notes')  String? deductionsNotes, @JsonKey(name: 'outstanding_dues_amount')  double outstandingDuesAmount, @JsonKey(name: 'refundable_amount')  double refundableAmount, @JsonKey(name: 'refund_approved_by')  String? refundApprovedBy, @JsonKey(name: 'refund_approved_at')  DateTime? refundApprovedAt, @JsonKey(name: 'refund_status')  DepositRefundStatus refundStatus, @JsonKey(name: 'refund_reference')  String? refundReference, @JsonKey(name: 'refund_processed_at')  DateTime? refundProcessedAt, @JsonKey(name: 'closed_at')  DateTime? closedAt, @JsonKey(name: 'closed_by')  String? closedBy, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaseMoveOut() when $default != null:
return $default(_that.id,_that.orgId,_that.leaseId,_that.unitId,_that.residentId,_that.renewalId,_that.status,_that.decisionRecordedAt,_that.reason,_that.initiatedBy,_that.inspectionDate,_that.inspectorName,_that.inspectorId,_that.damageFound,_that.damageDescription,_that.allKeysAndAccessItemsReturned,_that.inspectionNotes,_that.inspectionReportPath,_that.inspectionPhotoPaths,_that.inspectionCompletedAt,_that.securityDepositAmount,_that.deductionsAmount,_that.deductionsNotes,_that.outstandingDuesAmount,_that.refundableAmount,_that.refundApprovedBy,_that.refundApprovedAt,_that.refundStatus,_that.refundReference,_that.refundProcessedAt,_that.closedAt,_that.closedBy,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'org_id')  String orgId, @JsonKey(name: 'lease_id')  String leaseId, @JsonKey(name: 'unit_id')  String unitId, @JsonKey(name: 'resident_id')  String residentId, @JsonKey(name: 'renewal_id')  String? renewalId,  LeaseMoveOutStatus status, @JsonKey(name: 'decision_recorded_at')  DateTime decisionRecordedAt,  String? reason, @JsonKey(name: 'initiated_by')  String? initiatedBy, @JsonKey(name: 'inspection_date')  DateTime? inspectionDate, @JsonKey(name: 'inspector_name')  String? inspectorName, @JsonKey(name: 'inspector_id')  String? inspectorId, @JsonKey(name: 'damage_found')  bool damageFound, @JsonKey(name: 'damage_description')  String? damageDescription, @JsonKey(name: 'all_keys_and_access_items_returned')  bool allKeysAndAccessItemsReturned, @JsonKey(name: 'inspection_notes')  String? inspectionNotes, @JsonKey(name: 'inspection_report_path')  String? inspectionReportPath, @JsonKey(name: 'inspection_photo_paths')  List<String> inspectionPhotoPaths, @JsonKey(name: 'inspection_completed_at')  DateTime? inspectionCompletedAt, @JsonKey(name: 'security_deposit_amount')  double securityDepositAmount, @JsonKey(name: 'deductions_amount')  double deductionsAmount, @JsonKey(name: 'deductions_notes')  String? deductionsNotes, @JsonKey(name: 'outstanding_dues_amount')  double outstandingDuesAmount, @JsonKey(name: 'refundable_amount')  double refundableAmount, @JsonKey(name: 'refund_approved_by')  String? refundApprovedBy, @JsonKey(name: 'refund_approved_at')  DateTime? refundApprovedAt, @JsonKey(name: 'refund_status')  DepositRefundStatus refundStatus, @JsonKey(name: 'refund_reference')  String? refundReference, @JsonKey(name: 'refund_processed_at')  DateTime? refundProcessedAt, @JsonKey(name: 'closed_at')  DateTime? closedAt, @JsonKey(name: 'closed_by')  String? closedBy, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _LeaseMoveOut():
return $default(_that.id,_that.orgId,_that.leaseId,_that.unitId,_that.residentId,_that.renewalId,_that.status,_that.decisionRecordedAt,_that.reason,_that.initiatedBy,_that.inspectionDate,_that.inspectorName,_that.inspectorId,_that.damageFound,_that.damageDescription,_that.allKeysAndAccessItemsReturned,_that.inspectionNotes,_that.inspectionReportPath,_that.inspectionPhotoPaths,_that.inspectionCompletedAt,_that.securityDepositAmount,_that.deductionsAmount,_that.deductionsNotes,_that.outstandingDuesAmount,_that.refundableAmount,_that.refundApprovedBy,_that.refundApprovedAt,_that.refundStatus,_that.refundReference,_that.refundProcessedAt,_that.closedAt,_that.closedBy,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'org_id')  String orgId, @JsonKey(name: 'lease_id')  String leaseId, @JsonKey(name: 'unit_id')  String unitId, @JsonKey(name: 'resident_id')  String residentId, @JsonKey(name: 'renewal_id')  String? renewalId,  LeaseMoveOutStatus status, @JsonKey(name: 'decision_recorded_at')  DateTime decisionRecordedAt,  String? reason, @JsonKey(name: 'initiated_by')  String? initiatedBy, @JsonKey(name: 'inspection_date')  DateTime? inspectionDate, @JsonKey(name: 'inspector_name')  String? inspectorName, @JsonKey(name: 'inspector_id')  String? inspectorId, @JsonKey(name: 'damage_found')  bool damageFound, @JsonKey(name: 'damage_description')  String? damageDescription, @JsonKey(name: 'all_keys_and_access_items_returned')  bool allKeysAndAccessItemsReturned, @JsonKey(name: 'inspection_notes')  String? inspectionNotes, @JsonKey(name: 'inspection_report_path')  String? inspectionReportPath, @JsonKey(name: 'inspection_photo_paths')  List<String> inspectionPhotoPaths, @JsonKey(name: 'inspection_completed_at')  DateTime? inspectionCompletedAt, @JsonKey(name: 'security_deposit_amount')  double securityDepositAmount, @JsonKey(name: 'deductions_amount')  double deductionsAmount, @JsonKey(name: 'deductions_notes')  String? deductionsNotes, @JsonKey(name: 'outstanding_dues_amount')  double outstandingDuesAmount, @JsonKey(name: 'refundable_amount')  double refundableAmount, @JsonKey(name: 'refund_approved_by')  String? refundApprovedBy, @JsonKey(name: 'refund_approved_at')  DateTime? refundApprovedAt, @JsonKey(name: 'refund_status')  DepositRefundStatus refundStatus, @JsonKey(name: 'refund_reference')  String? refundReference, @JsonKey(name: 'refund_processed_at')  DateTime? refundProcessedAt, @JsonKey(name: 'closed_at')  DateTime? closedAt, @JsonKey(name: 'closed_by')  String? closedBy, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _LeaseMoveOut() when $default != null:
return $default(_that.id,_that.orgId,_that.leaseId,_that.unitId,_that.residentId,_that.renewalId,_that.status,_that.decisionRecordedAt,_that.reason,_that.initiatedBy,_that.inspectionDate,_that.inspectorName,_that.inspectorId,_that.damageFound,_that.damageDescription,_that.allKeysAndAccessItemsReturned,_that.inspectionNotes,_that.inspectionReportPath,_that.inspectionPhotoPaths,_that.inspectionCompletedAt,_that.securityDepositAmount,_that.deductionsAmount,_that.deductionsNotes,_that.outstandingDuesAmount,_that.refundableAmount,_that.refundApprovedBy,_that.refundApprovedAt,_that.refundStatus,_that.refundReference,_that.refundProcessedAt,_that.closedAt,_that.closedBy,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaseMoveOut implements LeaseMoveOut {
  const _LeaseMoveOut({required this.id, @JsonKey(name: 'org_id') required this.orgId, @JsonKey(name: 'lease_id') required this.leaseId, @JsonKey(name: 'unit_id') required this.unitId, @JsonKey(name: 'resident_id') required this.residentId, @JsonKey(name: 'renewal_id') this.renewalId, this.status = LeaseMoveOutStatus.confirmed, @JsonKey(name: 'decision_recorded_at') required this.decisionRecordedAt, this.reason, @JsonKey(name: 'initiated_by') this.initiatedBy, @JsonKey(name: 'inspection_date') this.inspectionDate, @JsonKey(name: 'inspector_name') this.inspectorName, @JsonKey(name: 'inspector_id') this.inspectorId, @JsonKey(name: 'damage_found') this.damageFound = false, @JsonKey(name: 'damage_description') this.damageDescription, @JsonKey(name: 'all_keys_and_access_items_returned') this.allKeysAndAccessItemsReturned = false, @JsonKey(name: 'inspection_notes') this.inspectionNotes, @JsonKey(name: 'inspection_report_path') this.inspectionReportPath, @JsonKey(name: 'inspection_photo_paths')  List<String> inspectionPhotoPaths = const [], @JsonKey(name: 'inspection_completed_at') this.inspectionCompletedAt, @JsonKey(name: 'security_deposit_amount') this.securityDepositAmount = 0, @JsonKey(name: 'deductions_amount') this.deductionsAmount = 0, @JsonKey(name: 'deductions_notes') this.deductionsNotes, @JsonKey(name: 'outstanding_dues_amount') this.outstandingDuesAmount = 0, @JsonKey(name: 'refundable_amount') this.refundableAmount = 0, @JsonKey(name: 'refund_approved_by') this.refundApprovedBy, @JsonKey(name: 'refund_approved_at') this.refundApprovedAt, @JsonKey(name: 'refund_status') this.refundStatus = DepositRefundStatus.pending, @JsonKey(name: 'refund_reference') this.refundReference, @JsonKey(name: 'refund_processed_at') this.refundProcessedAt, @JsonKey(name: 'closed_at') this.closedAt, @JsonKey(name: 'closed_by') this.closedBy, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt}): _inspectionPhotoPaths = inspectionPhotoPaths;
  factory _LeaseMoveOut.fromJson(Map<String, dynamic> json) => _$LeaseMoveOutFromJson(json);

@override final  String id;
@override@JsonKey(name: 'org_id') final  String orgId;
@override@JsonKey(name: 'lease_id') final  String leaseId;
@override@JsonKey(name: 'unit_id') final  String unitId;
@override@JsonKey(name: 'resident_id') final  String residentId;
@override@JsonKey(name: 'renewal_id') final  String? renewalId;
@override@JsonKey() final  LeaseMoveOutStatus status;
@override@JsonKey(name: 'decision_recorded_at') final  DateTime decisionRecordedAt;
@override final  String? reason;
@override@JsonKey(name: 'initiated_by') final  String? initiatedBy;
@override@JsonKey(name: 'inspection_date') final  DateTime? inspectionDate;
@override@JsonKey(name: 'inspector_name') final  String? inspectorName;
@override@JsonKey(name: 'inspector_id') final  String? inspectorId;
@override@JsonKey(name: 'damage_found') final  bool damageFound;
@override@JsonKey(name: 'damage_description') final  String? damageDescription;
@override@JsonKey(name: 'all_keys_and_access_items_returned') final  bool allKeysAndAccessItemsReturned;
@override@JsonKey(name: 'inspection_notes') final  String? inspectionNotes;
@override@JsonKey(name: 'inspection_report_path') final  String? inspectionReportPath;
 final  List<String> _inspectionPhotoPaths;
@override@JsonKey(name: 'inspection_photo_paths') List<String> get inspectionPhotoPaths {
  if (_inspectionPhotoPaths is EqualUnmodifiableListView) return _inspectionPhotoPaths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inspectionPhotoPaths);
}

@override@JsonKey(name: 'inspection_completed_at') final  DateTime? inspectionCompletedAt;
@override@JsonKey(name: 'security_deposit_amount') final  double securityDepositAmount;
@override@JsonKey(name: 'deductions_amount') final  double deductionsAmount;
@override@JsonKey(name: 'deductions_notes') final  String? deductionsNotes;
@override@JsonKey(name: 'outstanding_dues_amount') final  double outstandingDuesAmount;
@override@JsonKey(name: 'refundable_amount') final  double refundableAmount;
@override@JsonKey(name: 'refund_approved_by') final  String? refundApprovedBy;
@override@JsonKey(name: 'refund_approved_at') final  DateTime? refundApprovedAt;
@override@JsonKey(name: 'refund_status') final  DepositRefundStatus refundStatus;
@override@JsonKey(name: 'refund_reference') final  String? refundReference;
@override@JsonKey(name: 'refund_processed_at') final  DateTime? refundProcessedAt;
@override@JsonKey(name: 'closed_at') final  DateTime? closedAt;
@override@JsonKey(name: 'closed_by') final  String? closedBy;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of LeaseMoveOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaseMoveOutCopyWith<_LeaseMoveOut> get copyWith => __$LeaseMoveOutCopyWithImpl<_LeaseMoveOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaseMoveOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaseMoveOut&&(identical(other.id, id) || other.id == id)&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.leaseId, leaseId) || other.leaseId == leaseId)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.residentId, residentId) || other.residentId == residentId)&&(identical(other.renewalId, renewalId) || other.renewalId == renewalId)&&(identical(other.status, status) || other.status == status)&&(identical(other.decisionRecordedAt, decisionRecordedAt) || other.decisionRecordedAt == decisionRecordedAt)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.initiatedBy, initiatedBy) || other.initiatedBy == initiatedBy)&&(identical(other.inspectionDate, inspectionDate) || other.inspectionDate == inspectionDate)&&(identical(other.inspectorName, inspectorName) || other.inspectorName == inspectorName)&&(identical(other.inspectorId, inspectorId) || other.inspectorId == inspectorId)&&(identical(other.damageFound, damageFound) || other.damageFound == damageFound)&&(identical(other.damageDescription, damageDescription) || other.damageDescription == damageDescription)&&(identical(other.allKeysAndAccessItemsReturned, allKeysAndAccessItemsReturned) || other.allKeysAndAccessItemsReturned == allKeysAndAccessItemsReturned)&&(identical(other.inspectionNotes, inspectionNotes) || other.inspectionNotes == inspectionNotes)&&(identical(other.inspectionReportPath, inspectionReportPath) || other.inspectionReportPath == inspectionReportPath)&&const DeepCollectionEquality().equals(other.inspectionPhotoPaths, _inspectionPhotoPaths)&&(identical(other.inspectionCompletedAt, inspectionCompletedAt) || other.inspectionCompletedAt == inspectionCompletedAt)&&(identical(other.securityDepositAmount, securityDepositAmount) || other.securityDepositAmount == securityDepositAmount)&&(identical(other.deductionsAmount, deductionsAmount) || other.deductionsAmount == deductionsAmount)&&(identical(other.deductionsNotes, deductionsNotes) || other.deductionsNotes == deductionsNotes)&&(identical(other.outstandingDuesAmount, outstandingDuesAmount) || other.outstandingDuesAmount == outstandingDuesAmount)&&(identical(other.refundableAmount, refundableAmount) || other.refundableAmount == refundableAmount)&&(identical(other.refundApprovedBy, refundApprovedBy) || other.refundApprovedBy == refundApprovedBy)&&(identical(other.refundApprovedAt, refundApprovedAt) || other.refundApprovedAt == refundApprovedAt)&&(identical(other.refundStatus, refundStatus) || other.refundStatus == refundStatus)&&(identical(other.refundReference, refundReference) || other.refundReference == refundReference)&&(identical(other.refundProcessedAt, refundProcessedAt) || other.refundProcessedAt == refundProcessedAt)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt)&&(identical(other.closedBy, closedBy) || other.closedBy == closedBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,orgId,leaseId,unitId,residentId,renewalId,status,decisionRecordedAt,reason,initiatedBy,inspectionDate,inspectorName,inspectorId,damageFound,damageDescription,allKeysAndAccessItemsReturned,inspectionNotes,inspectionReportPath,const DeepCollectionEquality().hash(_inspectionPhotoPaths),inspectionCompletedAt,securityDepositAmount,deductionsAmount,deductionsNotes,outstandingDuesAmount,refundableAmount,refundApprovedBy,refundApprovedAt,refundStatus,refundReference,refundProcessedAt,closedAt,closedBy,createdAt,updatedAt]);
}

@override
String toString() {
    return 'LeaseMoveOut(id: $id, orgId: $orgId, leaseId: $leaseId, unitId: $unitId, residentId: $residentId, renewalId: $renewalId, status: $status, decisionRecordedAt: $decisionRecordedAt, reason: $reason, initiatedBy: $initiatedBy, inspectionDate: $inspectionDate, inspectorName: $inspectorName, inspectorId: $inspectorId, damageFound: $damageFound, damageDescription: $damageDescription, allKeysAndAccessItemsReturned: $allKeysAndAccessItemsReturned, inspectionNotes: $inspectionNotes, inspectionReportPath: $inspectionReportPath, inspectionPhotoPaths: $inspectionPhotoPaths, inspectionCompletedAt: $inspectionCompletedAt, securityDepositAmount: $securityDepositAmount, deductionsAmount: $deductionsAmount, deductionsNotes: $deductionsNotes, outstandingDuesAmount: $outstandingDuesAmount, refundableAmount: $refundableAmount, refundApprovedBy: $refundApprovedBy, refundApprovedAt: $refundApprovedAt, refundStatus: $refundStatus, refundReference: $refundReference, refundProcessedAt: $refundProcessedAt, closedAt: $closedAt, closedBy: $closedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$LeaseMoveOutCopyWith<$Res> implements $LeaseMoveOutCopyWith<$Res> {
  factory _$LeaseMoveOutCopyWith(_LeaseMoveOut value, $Res Function(_LeaseMoveOut) _then) = __$LeaseMoveOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'org_id') String orgId,@JsonKey(name: 'lease_id') String leaseId,@JsonKey(name: 'unit_id') String unitId,@JsonKey(name: 'resident_id') String residentId,@JsonKey(name: 'renewal_id') String? renewalId, LeaseMoveOutStatus status,@JsonKey(name: 'decision_recorded_at') DateTime decisionRecordedAt, String? reason,@JsonKey(name: 'initiated_by') String? initiatedBy,@JsonKey(name: 'inspection_date') DateTime? inspectionDate,@JsonKey(name: 'inspector_name') String? inspectorName,@JsonKey(name: 'inspector_id') String? inspectorId,@JsonKey(name: 'damage_found') bool damageFound,@JsonKey(name: 'damage_description') String? damageDescription,@JsonKey(name: 'all_keys_and_access_items_returned') bool allKeysAndAccessItemsReturned,@JsonKey(name: 'inspection_notes') String? inspectionNotes,@JsonKey(name: 'inspection_report_path') String? inspectionReportPath,@JsonKey(name: 'inspection_photo_paths') List<String> inspectionPhotoPaths,@JsonKey(name: 'inspection_completed_at') DateTime? inspectionCompletedAt,@JsonKey(name: 'security_deposit_amount') double securityDepositAmount,@JsonKey(name: 'deductions_amount') double deductionsAmount,@JsonKey(name: 'deductions_notes') String? deductionsNotes,@JsonKey(name: 'outstanding_dues_amount') double outstandingDuesAmount,@JsonKey(name: 'refundable_amount') double refundableAmount,@JsonKey(name: 'refund_approved_by') String? refundApprovedBy,@JsonKey(name: 'refund_approved_at') DateTime? refundApprovedAt,@JsonKey(name: 'refund_status') DepositRefundStatus refundStatus,@JsonKey(name: 'refund_reference') String? refundReference,@JsonKey(name: 'refund_processed_at') DateTime? refundProcessedAt,@JsonKey(name: 'closed_at') DateTime? closedAt,@JsonKey(name: 'closed_by') String? closedBy,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class __$LeaseMoveOutCopyWithImpl<$Res>
    implements _$LeaseMoveOutCopyWith<$Res> {
  __$LeaseMoveOutCopyWithImpl(this._self, this._then);

  final _LeaseMoveOut _self;
  final $Res Function(_LeaseMoveOut) _then;

/// Create a copy of LeaseMoveOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orgId = null,Object? leaseId = null,Object? unitId = null,Object? residentId = null,Object? renewalId = freezed,Object? status = null,Object? decisionRecordedAt = null,Object? reason = freezed,Object? initiatedBy = freezed,Object? inspectionDate = freezed,Object? inspectorName = freezed,Object? inspectorId = freezed,Object? damageFound = null,Object? damageDescription = freezed,Object? allKeysAndAccessItemsReturned = null,Object? inspectionNotes = freezed,Object? inspectionReportPath = freezed,Object? inspectionPhotoPaths = null,Object? inspectionCompletedAt = freezed,Object? securityDepositAmount = null,Object? deductionsAmount = null,Object? deductionsNotes = freezed,Object? outstandingDuesAmount = null,Object? refundableAmount = null,Object? refundApprovedBy = freezed,Object? refundApprovedAt = freezed,Object? refundStatus = null,Object? refundReference = freezed,Object? refundProcessedAt = freezed,Object? closedAt = freezed,Object? closedBy = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_LeaseMoveOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as String,leaseId: null == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,residentId: null == residentId ? _self.residentId : residentId // ignore: cast_nullable_to_non_nullable
as String,renewalId: freezed == renewalId ? _self.renewalId : renewalId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeaseMoveOutStatus,decisionRecordedAt: null == decisionRecordedAt ? _self.decisionRecordedAt : decisionRecordedAt // ignore: cast_nullable_to_non_nullable
as DateTime,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,initiatedBy: freezed == initiatedBy ? _self.initiatedBy : initiatedBy // ignore: cast_nullable_to_non_nullable
as String?,inspectionDate: freezed == inspectionDate ? _self.inspectionDate : inspectionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,inspectorName: freezed == inspectorName ? _self.inspectorName : inspectorName // ignore: cast_nullable_to_non_nullable
as String?,inspectorId: freezed == inspectorId ? _self.inspectorId : inspectorId // ignore: cast_nullable_to_non_nullable
as String?,damageFound: null == damageFound ? _self.damageFound : damageFound // ignore: cast_nullable_to_non_nullable
as bool,damageDescription: freezed == damageDescription ? _self.damageDescription : damageDescription // ignore: cast_nullable_to_non_nullable
as String?,allKeysAndAccessItemsReturned: null == allKeysAndAccessItemsReturned ? _self.allKeysAndAccessItemsReturned : allKeysAndAccessItemsReturned // ignore: cast_nullable_to_non_nullable
as bool,inspectionNotes: freezed == inspectionNotes ? _self.inspectionNotes : inspectionNotes // ignore: cast_nullable_to_non_nullable
as String?,inspectionReportPath: freezed == inspectionReportPath ? _self.inspectionReportPath : inspectionReportPath // ignore: cast_nullable_to_non_nullable
as String?,inspectionPhotoPaths: null == inspectionPhotoPaths ? _self._inspectionPhotoPaths : inspectionPhotoPaths // ignore: cast_nullable_to_non_nullable
as List<String>,inspectionCompletedAt: freezed == inspectionCompletedAt ? _self.inspectionCompletedAt : inspectionCompletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,securityDepositAmount: null == securityDepositAmount ? _self.securityDepositAmount : securityDepositAmount // ignore: cast_nullable_to_non_nullable
as double,deductionsAmount: null == deductionsAmount ? _self.deductionsAmount : deductionsAmount // ignore: cast_nullable_to_non_nullable
as double,deductionsNotes: freezed == deductionsNotes ? _self.deductionsNotes : deductionsNotes // ignore: cast_nullable_to_non_nullable
as String?,outstandingDuesAmount: null == outstandingDuesAmount ? _self.outstandingDuesAmount : outstandingDuesAmount // ignore: cast_nullable_to_non_nullable
as double,refundableAmount: null == refundableAmount ? _self.refundableAmount : refundableAmount // ignore: cast_nullable_to_non_nullable
as double,refundApprovedBy: freezed == refundApprovedBy ? _self.refundApprovedBy : refundApprovedBy // ignore: cast_nullable_to_non_nullable
as String?,refundApprovedAt: freezed == refundApprovedAt ? _self.refundApprovedAt : refundApprovedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,refundStatus: null == refundStatus ? _self.refundStatus : refundStatus // ignore: cast_nullable_to_non_nullable
as DepositRefundStatus,refundReference: freezed == refundReference ? _self.refundReference : refundReference // ignore: cast_nullable_to_non_nullable
as String?,refundProcessedAt: freezed == refundProcessedAt ? _self.refundProcessedAt : refundProcessedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,closedBy: freezed == closedBy ? _self.closedBy : closedBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
