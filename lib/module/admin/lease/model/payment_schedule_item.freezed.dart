// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_schedule_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentScheduleItem {

 String get title;@JsonKey(name: 'due_date') DateTime get dueDate; double get amount;@JsonKey(name: 'is_security_deposit') bool get isSecurityDeposit;
/// Create a copy of PaymentScheduleItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentScheduleItemCopyWith<PaymentScheduleItem> get copyWith => _$PaymentScheduleItemCopyWithImpl<PaymentScheduleItem>(this as PaymentScheduleItem, _$identity);

  /// Serializes this PaymentScheduleItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaymentScheduleItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentScheduleItem&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.isSecurityDeposit, _this.isSecurityDeposit) || other.isSecurityDeposit == _this.isSecurityDeposit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaymentScheduleItem;
  return Object.hash(runtimeType,_this.title,_this.dueDate,_this.amount,_this.isSecurityDeposit);
}

@override
String toString() {
  final _this = this as PaymentScheduleItem;
  return 'PaymentScheduleItem(title: ${_this.title}, dueDate: ${_this.dueDate}, amount: ${_this.amount}, isSecurityDeposit: ${_this.isSecurityDeposit})';
}


}

/// @nodoc
abstract mixin class $PaymentScheduleItemCopyWith<$Res>  {
  factory $PaymentScheduleItemCopyWith(PaymentScheduleItem value, $Res Function(PaymentScheduleItem) _then) = _$PaymentScheduleItemCopyWithImpl;
@useResult
$Res call({
 String title,@JsonKey(name: 'due_date') DateTime dueDate, double amount,@JsonKey(name: 'is_security_deposit') bool isSecurityDeposit
});




}
/// @nodoc
class _$PaymentScheduleItemCopyWithImpl<$Res>
    implements $PaymentScheduleItemCopyWith<$Res> {
  _$PaymentScheduleItemCopyWithImpl(this._self, this._then);

  final PaymentScheduleItem _self;
  final $Res Function(PaymentScheduleItem) _then;

/// Create a copy of PaymentScheduleItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? dueDate = null,Object? amount = null,Object? isSecurityDeposit = null,}) {
  return _then(PaymentScheduleItem(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,isSecurityDeposit: null == isSecurityDeposit ? _self.isSecurityDeposit : isSecurityDeposit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentScheduleItem].
extension PaymentScheduleItemPatterns on PaymentScheduleItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentScheduleItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentScheduleItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentScheduleItem value)  $default,){
final _that = this;
switch (_that) {
case _PaymentScheduleItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentScheduleItem value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentScheduleItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title, @JsonKey(name: 'due_date')  DateTime dueDate,  double amount, @JsonKey(name: 'is_security_deposit')  bool isSecurityDeposit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentScheduleItem() when $default != null:
return $default(_that.title,_that.dueDate,_that.amount,_that.isSecurityDeposit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title, @JsonKey(name: 'due_date')  DateTime dueDate,  double amount, @JsonKey(name: 'is_security_deposit')  bool isSecurityDeposit)  $default,) {final _that = this;
switch (_that) {
case _PaymentScheduleItem():
return $default(_that.title,_that.dueDate,_that.amount,_that.isSecurityDeposit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title, @JsonKey(name: 'due_date')  DateTime dueDate,  double amount, @JsonKey(name: 'is_security_deposit')  bool isSecurityDeposit)?  $default,) {final _that = this;
switch (_that) {
case _PaymentScheduleItem() when $default != null:
return $default(_that.title,_that.dueDate,_that.amount,_that.isSecurityDeposit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentScheduleItem implements PaymentScheduleItem {
  const _PaymentScheduleItem({required this.title, @JsonKey(name: 'due_date') required this.dueDate, required this.amount, @JsonKey(name: 'is_security_deposit') this.isSecurityDeposit = false});
  factory _PaymentScheduleItem.fromJson(Map<String, dynamic> json) => _$PaymentScheduleItemFromJson(json);

@override final  String title;
@override@JsonKey(name: 'due_date') final  DateTime dueDate;
@override final  double amount;
@override@JsonKey(name: 'is_security_deposit') final  bool isSecurityDeposit;

/// Create a copy of PaymentScheduleItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentScheduleItemCopyWith<_PaymentScheduleItem> get copyWith => __$PaymentScheduleItemCopyWithImpl<_PaymentScheduleItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentScheduleItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentScheduleItem&&(identical(other.title, title) || other.title == title)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isSecurityDeposit, isSecurityDeposit) || other.isSecurityDeposit == isSecurityDeposit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,dueDate,amount,isSecurityDeposit);
}

@override
String toString() {
    return 'PaymentScheduleItem(title: $title, dueDate: $dueDate, amount: $amount, isSecurityDeposit: $isSecurityDeposit)';
}


}

/// @nodoc
abstract mixin class _$PaymentScheduleItemCopyWith<$Res> implements $PaymentScheduleItemCopyWith<$Res> {
  factory _$PaymentScheduleItemCopyWith(_PaymentScheduleItem value, $Res Function(_PaymentScheduleItem) _then) = __$PaymentScheduleItemCopyWithImpl;
@override @useResult
$Res call({
 String title,@JsonKey(name: 'due_date') DateTime dueDate, double amount,@JsonKey(name: 'is_security_deposit') bool isSecurityDeposit
});




}
/// @nodoc
class __$PaymentScheduleItemCopyWithImpl<$Res>
    implements _$PaymentScheduleItemCopyWith<$Res> {
  __$PaymentScheduleItemCopyWithImpl(this._self, this._then);

  final _PaymentScheduleItem _self;
  final $Res Function(_PaymentScheduleItem) _then;

/// Create a copy of PaymentScheduleItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? dueDate = null,Object? amount = null,Object? isSecurityDeposit = null,}) {
  return _then(_PaymentScheduleItem(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,isSecurityDeposit: null == isSecurityDeposit ? _self.isSecurityDeposit : isSecurityDeposit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
