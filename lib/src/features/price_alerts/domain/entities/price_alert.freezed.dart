// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'price_alert.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PriceAlertQuote {

 String get code; double? get last; double? get high; double? get low; double? get prevClose; double? get changePct; DateTime? get tradeDate; DateTime? get asOf; PriceAlertQuoteSource get source; bool get suspended;
/// Create a copy of PriceAlertQuote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceAlertQuoteCopyWith<PriceAlertQuote> get copyWith => _$PriceAlertQuoteCopyWithImpl<PriceAlertQuote>(this as PriceAlertQuote, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PriceAlertQuote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceAlertQuote&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.last, _this.last) || other.last == _this.last)&&(identical(other.high, _this.high) || other.high == _this.high)&&(identical(other.low, _this.low) || other.low == _this.low)&&(identical(other.prevClose, _this.prevClose) || other.prevClose == _this.prevClose)&&(identical(other.changePct, _this.changePct) || other.changePct == _this.changePct)&&(identical(other.tradeDate, _this.tradeDate) || other.tradeDate == _this.tradeDate)&&(identical(other.asOf, _this.asOf) || other.asOf == _this.asOf)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.suspended, _this.suspended) || other.suspended == _this.suspended));
}


@override
int get hashCode {
  final _this = this as PriceAlertQuote;
  return Object.hash(runtimeType,_this.code,_this.last,_this.high,_this.low,_this.prevClose,_this.changePct,_this.tradeDate,_this.asOf,_this.source,_this.suspended);
}

@override
String toString() {
  final _this = this as PriceAlertQuote;
  return 'PriceAlertQuote(code: ${_this.code}, last: ${_this.last}, high: ${_this.high}, low: ${_this.low}, prevClose: ${_this.prevClose}, changePct: ${_this.changePct}, tradeDate: ${_this.tradeDate}, asOf: ${_this.asOf}, source: ${_this.source}, suspended: ${_this.suspended})';
}


}

/// @nodoc
abstract mixin class $PriceAlertQuoteCopyWith<$Res>  {
  factory $PriceAlertQuoteCopyWith(PriceAlertQuote value, $Res Function(PriceAlertQuote) _then) = _$PriceAlertQuoteCopyWithImpl;
@useResult
$Res call({
 String code, double? last, double? high, double? low, double? prevClose, double? changePct, DateTime? tradeDate, DateTime? asOf, PriceAlertQuoteSource source, bool suspended
});




}
/// @nodoc
class _$PriceAlertQuoteCopyWithImpl<$Res>
    implements $PriceAlertQuoteCopyWith<$Res> {
  _$PriceAlertQuoteCopyWithImpl(this._self, this._then);

  final PriceAlertQuote _self;
  final $Res Function(PriceAlertQuote) _then;

/// Create a copy of PriceAlertQuote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? last = freezed,Object? high = freezed,Object? low = freezed,Object? prevClose = freezed,Object? changePct = freezed,Object? tradeDate = freezed,Object? asOf = freezed,Object? source = null,Object? suspended = null,}) {
  return _then(PriceAlertQuote(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,last: freezed == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as double?,high: freezed == high ? _self.high : high // ignore: cast_nullable_to_non_nullable
as double?,low: freezed == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as double?,prevClose: freezed == prevClose ? _self.prevClose : prevClose // ignore: cast_nullable_to_non_nullable
as double?,changePct: freezed == changePct ? _self.changePct : changePct // ignore: cast_nullable_to_non_nullable
as double?,tradeDate: freezed == tradeDate ? _self.tradeDate : tradeDate // ignore: cast_nullable_to_non_nullable
as DateTime?,asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as DateTime?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as PriceAlertQuoteSource,suspended: null == suspended ? _self.suspended : suspended // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PriceAlertQuote].
extension PriceAlertQuotePatterns on PriceAlertQuote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceAlertQuote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceAlertQuote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceAlertQuote value)  $default,){
final _that = this;
switch (_that) {
case _PriceAlertQuote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceAlertQuote value)?  $default,){
final _that = this;
switch (_that) {
case _PriceAlertQuote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  double? last,  double? high,  double? low,  double? prevClose,  double? changePct,  DateTime? tradeDate,  DateTime? asOf,  PriceAlertQuoteSource source,  bool suspended)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceAlertQuote() when $default != null:
return $default(_that.code,_that.last,_that.high,_that.low,_that.prevClose,_that.changePct,_that.tradeDate,_that.asOf,_that.source,_that.suspended);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  double? last,  double? high,  double? low,  double? prevClose,  double? changePct,  DateTime? tradeDate,  DateTime? asOf,  PriceAlertQuoteSource source,  bool suspended)  $default,) {final _that = this;
switch (_that) {
case _PriceAlertQuote():
return $default(_that.code,_that.last,_that.high,_that.low,_that.prevClose,_that.changePct,_that.tradeDate,_that.asOf,_that.source,_that.suspended);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  double? last,  double? high,  double? low,  double? prevClose,  double? changePct,  DateTime? tradeDate,  DateTime? asOf,  PriceAlertQuoteSource source,  bool suspended)?  $default,) {final _that = this;
switch (_that) {
case _PriceAlertQuote() when $default != null:
return $default(_that.code,_that.last,_that.high,_that.low,_that.prevClose,_that.changePct,_that.tradeDate,_that.asOf,_that.source,_that.suspended);case _:
  return null;

}
}

}

/// @nodoc


class _PriceAlertQuote extends PriceAlertQuote {
  const _PriceAlertQuote({required this.code, this.last, this.high, this.low, this.prevClose, this.changePct, this.tradeDate, this.asOf, this.source = PriceAlertQuoteSource.intraday, this.suspended = false}): super._();
  

@override final  String code;
@override final  double? last;
@override final  double? high;
@override final  double? low;
@override final  double? prevClose;
@override final  double? changePct;
@override final  DateTime? tradeDate;
@override final  DateTime? asOf;
@override@JsonKey() final  PriceAlertQuoteSource source;
@override@JsonKey() final  bool suspended;

/// Create a copy of PriceAlertQuote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceAlertQuoteCopyWith<_PriceAlertQuote> get copyWith => __$PriceAlertQuoteCopyWithImpl<_PriceAlertQuote>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceAlertQuote&&(identical(other.code, code) || other.code == code)&&(identical(other.last, last) || other.last == last)&&(identical(other.high, high) || other.high == high)&&(identical(other.low, low) || other.low == low)&&(identical(other.prevClose, prevClose) || other.prevClose == prevClose)&&(identical(other.changePct, changePct) || other.changePct == changePct)&&(identical(other.tradeDate, tradeDate) || other.tradeDate == tradeDate)&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.source, source) || other.source == source)&&(identical(other.suspended, suspended) || other.suspended == suspended));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,last,high,low,prevClose,changePct,tradeDate,asOf,source,suspended);
}

@override
String toString() {
    return 'PriceAlertQuote(code: $code, last: $last, high: $high, low: $low, prevClose: $prevClose, changePct: $changePct, tradeDate: $tradeDate, asOf: $asOf, source: $source, suspended: $suspended)';
}


}

/// @nodoc
abstract mixin class _$PriceAlertQuoteCopyWith<$Res> implements $PriceAlertQuoteCopyWith<$Res> {
  factory _$PriceAlertQuoteCopyWith(_PriceAlertQuote value, $Res Function(_PriceAlertQuote) _then) = __$PriceAlertQuoteCopyWithImpl;
@override @useResult
$Res call({
 String code, double? last, double? high, double? low, double? prevClose, double? changePct, DateTime? tradeDate, DateTime? asOf, PriceAlertQuoteSource source, bool suspended
});




}
/// @nodoc
class __$PriceAlertQuoteCopyWithImpl<$Res>
    implements _$PriceAlertQuoteCopyWith<$Res> {
  __$PriceAlertQuoteCopyWithImpl(this._self, this._then);

  final _PriceAlertQuote _self;
  final $Res Function(_PriceAlertQuote) _then;

/// Create a copy of PriceAlertQuote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? last = freezed,Object? high = freezed,Object? low = freezed,Object? prevClose = freezed,Object? changePct = freezed,Object? tradeDate = freezed,Object? asOf = freezed,Object? source = null,Object? suspended = null,}) {
  return _then(_PriceAlertQuote(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,last: freezed == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as double?,high: freezed == high ? _self.high : high // ignore: cast_nullable_to_non_nullable
as double?,low: freezed == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as double?,prevClose: freezed == prevClose ? _self.prevClose : prevClose // ignore: cast_nullable_to_non_nullable
as double?,changePct: freezed == changePct ? _self.changePct : changePct // ignore: cast_nullable_to_non_nullable
as double?,tradeDate: freezed == tradeDate ? _self.tradeDate : tradeDate // ignore: cast_nullable_to_non_nullable
as DateTime?,asOf: freezed == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as DateTime?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as PriceAlertQuoteSource,suspended: null == suspended ? _self.suspended : suspended // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$PriceAlert {

 String get id; String get stockCode; PriceAlertKind get kind; PriceAlertStatus get status; int get expiryDays; int? get targetPrice; double? get percent; PriceAlertDirection? get direction; int? get refPrice; String? get note; String? get voidReason; DateTime? get createdAt; DateTime? get armedAt; DateTime? get expiresAt; DateTime? get triggeredAt; DateTime? get triggeredAsOf; PriceAlertDirection? get triggeredDirection; double? get triggeredPrice; double? get triggeredBase; double? get triggeredChange; PriceAlertQuote? get quote; double? get refChange;
/// Create a copy of PriceAlert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceAlertCopyWith<PriceAlert> get copyWith => _$PriceAlertCopyWithImpl<PriceAlert>(this as PriceAlert, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PriceAlert;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceAlert&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.stockCode, _this.stockCode) || other.stockCode == _this.stockCode)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.expiryDays, _this.expiryDays) || other.expiryDays == _this.expiryDays)&&(identical(other.targetPrice, _this.targetPrice) || other.targetPrice == _this.targetPrice)&&(identical(other.percent, _this.percent) || other.percent == _this.percent)&&(identical(other.direction, _this.direction) || other.direction == _this.direction)&&(identical(other.refPrice, _this.refPrice) || other.refPrice == _this.refPrice)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.voidReason, _this.voidReason) || other.voidReason == _this.voidReason)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.armedAt, _this.armedAt) || other.armedAt == _this.armedAt)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.triggeredAt, _this.triggeredAt) || other.triggeredAt == _this.triggeredAt)&&(identical(other.triggeredAsOf, _this.triggeredAsOf) || other.triggeredAsOf == _this.triggeredAsOf)&&(identical(other.triggeredDirection, _this.triggeredDirection) || other.triggeredDirection == _this.triggeredDirection)&&(identical(other.triggeredPrice, _this.triggeredPrice) || other.triggeredPrice == _this.triggeredPrice)&&(identical(other.triggeredBase, _this.triggeredBase) || other.triggeredBase == _this.triggeredBase)&&(identical(other.triggeredChange, _this.triggeredChange) || other.triggeredChange == _this.triggeredChange)&&(identical(other.quote, _this.quote) || other.quote == _this.quote)&&(identical(other.refChange, _this.refChange) || other.refChange == _this.refChange));
}


@override
int get hashCode {
  final _this = this as PriceAlert;
  return Object.hashAll([runtimeType,_this.id,_this.stockCode,_this.kind,_this.status,_this.expiryDays,_this.targetPrice,_this.percent,_this.direction,_this.refPrice,_this.note,_this.voidReason,_this.createdAt,_this.armedAt,_this.expiresAt,_this.triggeredAt,_this.triggeredAsOf,_this.triggeredDirection,_this.triggeredPrice,_this.triggeredBase,_this.triggeredChange,_this.quote,_this.refChange]);
}

@override
String toString() {
  final _this = this as PriceAlert;
  return 'PriceAlert(id: ${_this.id}, stockCode: ${_this.stockCode}, kind: ${_this.kind}, status: ${_this.status}, expiryDays: ${_this.expiryDays}, targetPrice: ${_this.targetPrice}, percent: ${_this.percent}, direction: ${_this.direction}, refPrice: ${_this.refPrice}, note: ${_this.note}, voidReason: ${_this.voidReason}, createdAt: ${_this.createdAt}, armedAt: ${_this.armedAt}, expiresAt: ${_this.expiresAt}, triggeredAt: ${_this.triggeredAt}, triggeredAsOf: ${_this.triggeredAsOf}, triggeredDirection: ${_this.triggeredDirection}, triggeredPrice: ${_this.triggeredPrice}, triggeredBase: ${_this.triggeredBase}, triggeredChange: ${_this.triggeredChange}, quote: ${_this.quote}, refChange: ${_this.refChange})';
}


}

/// @nodoc
abstract mixin class $PriceAlertCopyWith<$Res>  {
  factory $PriceAlertCopyWith(PriceAlert value, $Res Function(PriceAlert) _then) = _$PriceAlertCopyWithImpl;
@useResult
$Res call({
 String id, String stockCode, PriceAlertKind kind, PriceAlertStatus status, int expiryDays, int? targetPrice, double? percent, PriceAlertDirection? direction, int? refPrice, String? note, String? voidReason, DateTime? createdAt, DateTime? armedAt, DateTime? expiresAt, DateTime? triggeredAt, DateTime? triggeredAsOf, PriceAlertDirection? triggeredDirection, double? triggeredPrice, double? triggeredBase, double? triggeredChange, PriceAlertQuote? quote, double? refChange
});


$PriceAlertQuoteCopyWith<$Res>? get quote;

}
/// @nodoc
class _$PriceAlertCopyWithImpl<$Res>
    implements $PriceAlertCopyWith<$Res> {
  _$PriceAlertCopyWithImpl(this._self, this._then);

  final PriceAlert _self;
  final $Res Function(PriceAlert) _then;

/// Create a copy of PriceAlert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stockCode = null,Object? kind = null,Object? status = null,Object? expiryDays = null,Object? targetPrice = freezed,Object? percent = freezed,Object? direction = freezed,Object? refPrice = freezed,Object? note = freezed,Object? voidReason = freezed,Object? createdAt = freezed,Object? armedAt = freezed,Object? expiresAt = freezed,Object? triggeredAt = freezed,Object? triggeredAsOf = freezed,Object? triggeredDirection = freezed,Object? triggeredPrice = freezed,Object? triggeredBase = freezed,Object? triggeredChange = freezed,Object? quote = freezed,Object? refChange = freezed,}) {
  return _then(PriceAlert(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stockCode: null == stockCode ? _self.stockCode : stockCode // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PriceAlertKind,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PriceAlertStatus,expiryDays: null == expiryDays ? _self.expiryDays : expiryDays // ignore: cast_nullable_to_non_nullable
as int,targetPrice: freezed == targetPrice ? _self.targetPrice : targetPrice // ignore: cast_nullable_to_non_nullable
as int?,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double?,direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as PriceAlertDirection?,refPrice: freezed == refPrice ? _self.refPrice : refPrice // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,voidReason: freezed == voidReason ? _self.voidReason : voidReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,armedAt: freezed == armedAt ? _self.armedAt : armedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,triggeredAt: freezed == triggeredAt ? _self.triggeredAt : triggeredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,triggeredAsOf: freezed == triggeredAsOf ? _self.triggeredAsOf : triggeredAsOf // ignore: cast_nullable_to_non_nullable
as DateTime?,triggeredDirection: freezed == triggeredDirection ? _self.triggeredDirection : triggeredDirection // ignore: cast_nullable_to_non_nullable
as PriceAlertDirection?,triggeredPrice: freezed == triggeredPrice ? _self.triggeredPrice : triggeredPrice // ignore: cast_nullable_to_non_nullable
as double?,triggeredBase: freezed == triggeredBase ? _self.triggeredBase : triggeredBase // ignore: cast_nullable_to_non_nullable
as double?,triggeredChange: freezed == triggeredChange ? _self.triggeredChange : triggeredChange // ignore: cast_nullable_to_non_nullable
as double?,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as PriceAlertQuote?,refChange: freezed == refChange ? _self.refChange : refChange // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of PriceAlert
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceAlertQuoteCopyWith<$Res>? get quote {
    if (_self.quote == null) {
    return null;
  }

  return $PriceAlertQuoteCopyWith<$Res>(_self.quote!, (value) {
    return _then(_self.copyWith(quote: value));
  });
}
}


/// Adds pattern-matching-related methods to [PriceAlert].
extension PriceAlertPatterns on PriceAlert {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceAlert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceAlert() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceAlert value)  $default,){
final _that = this;
switch (_that) {
case _PriceAlert():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceAlert value)?  $default,){
final _that = this;
switch (_that) {
case _PriceAlert() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String stockCode,  PriceAlertKind kind,  PriceAlertStatus status,  int expiryDays,  int? targetPrice,  double? percent,  PriceAlertDirection? direction,  int? refPrice,  String? note,  String? voidReason,  DateTime? createdAt,  DateTime? armedAt,  DateTime? expiresAt,  DateTime? triggeredAt,  DateTime? triggeredAsOf,  PriceAlertDirection? triggeredDirection,  double? triggeredPrice,  double? triggeredBase,  double? triggeredChange,  PriceAlertQuote? quote,  double? refChange)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceAlert() when $default != null:
return $default(_that.id,_that.stockCode,_that.kind,_that.status,_that.expiryDays,_that.targetPrice,_that.percent,_that.direction,_that.refPrice,_that.note,_that.voidReason,_that.createdAt,_that.armedAt,_that.expiresAt,_that.triggeredAt,_that.triggeredAsOf,_that.triggeredDirection,_that.triggeredPrice,_that.triggeredBase,_that.triggeredChange,_that.quote,_that.refChange);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String stockCode,  PriceAlertKind kind,  PriceAlertStatus status,  int expiryDays,  int? targetPrice,  double? percent,  PriceAlertDirection? direction,  int? refPrice,  String? note,  String? voidReason,  DateTime? createdAt,  DateTime? armedAt,  DateTime? expiresAt,  DateTime? triggeredAt,  DateTime? triggeredAsOf,  PriceAlertDirection? triggeredDirection,  double? triggeredPrice,  double? triggeredBase,  double? triggeredChange,  PriceAlertQuote? quote,  double? refChange)  $default,) {final _that = this;
switch (_that) {
case _PriceAlert():
return $default(_that.id,_that.stockCode,_that.kind,_that.status,_that.expiryDays,_that.targetPrice,_that.percent,_that.direction,_that.refPrice,_that.note,_that.voidReason,_that.createdAt,_that.armedAt,_that.expiresAt,_that.triggeredAt,_that.triggeredAsOf,_that.triggeredDirection,_that.triggeredPrice,_that.triggeredBase,_that.triggeredChange,_that.quote,_that.refChange);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String stockCode,  PriceAlertKind kind,  PriceAlertStatus status,  int expiryDays,  int? targetPrice,  double? percent,  PriceAlertDirection? direction,  int? refPrice,  String? note,  String? voidReason,  DateTime? createdAt,  DateTime? armedAt,  DateTime? expiresAt,  DateTime? triggeredAt,  DateTime? triggeredAsOf,  PriceAlertDirection? triggeredDirection,  double? triggeredPrice,  double? triggeredBase,  double? triggeredChange,  PriceAlertQuote? quote,  double? refChange)?  $default,) {final _that = this;
switch (_that) {
case _PriceAlert() when $default != null:
return $default(_that.id,_that.stockCode,_that.kind,_that.status,_that.expiryDays,_that.targetPrice,_that.percent,_that.direction,_that.refPrice,_that.note,_that.voidReason,_that.createdAt,_that.armedAt,_that.expiresAt,_that.triggeredAt,_that.triggeredAsOf,_that.triggeredDirection,_that.triggeredPrice,_that.triggeredBase,_that.triggeredChange,_that.quote,_that.refChange);case _:
  return null;

}
}

}

/// @nodoc


class _PriceAlert extends PriceAlert {
  const _PriceAlert({required this.id, required this.stockCode, required this.kind, required this.status, required this.expiryDays, this.targetPrice, this.percent, this.direction, this.refPrice, this.note, this.voidReason, this.createdAt, this.armedAt, this.expiresAt, this.triggeredAt, this.triggeredAsOf, this.triggeredDirection, this.triggeredPrice, this.triggeredBase, this.triggeredChange, this.quote, this.refChange}): super._();
  

@override final  String id;
@override final  String stockCode;
@override final  PriceAlertKind kind;
@override final  PriceAlertStatus status;
@override final  int expiryDays;
@override final  int? targetPrice;
@override final  double? percent;
@override final  PriceAlertDirection? direction;
@override final  int? refPrice;
@override final  String? note;
@override final  String? voidReason;
@override final  DateTime? createdAt;
@override final  DateTime? armedAt;
@override final  DateTime? expiresAt;
@override final  DateTime? triggeredAt;
@override final  DateTime? triggeredAsOf;
@override final  PriceAlertDirection? triggeredDirection;
@override final  double? triggeredPrice;
@override final  double? triggeredBase;
@override final  double? triggeredChange;
@override final  PriceAlertQuote? quote;
@override final  double? refChange;

/// Create a copy of PriceAlert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceAlertCopyWith<_PriceAlert> get copyWith => __$PriceAlertCopyWithImpl<_PriceAlert>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceAlert&&(identical(other.id, id) || other.id == id)&&(identical(other.stockCode, stockCode) || other.stockCode == stockCode)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.expiryDays, expiryDays) || other.expiryDays == expiryDays)&&(identical(other.targetPrice, targetPrice) || other.targetPrice == targetPrice)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.refPrice, refPrice) || other.refPrice == refPrice)&&(identical(other.note, note) || other.note == note)&&(identical(other.voidReason, voidReason) || other.voidReason == voidReason)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.armedAt, armedAt) || other.armedAt == armedAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.triggeredAt, triggeredAt) || other.triggeredAt == triggeredAt)&&(identical(other.triggeredAsOf, triggeredAsOf) || other.triggeredAsOf == triggeredAsOf)&&(identical(other.triggeredDirection, triggeredDirection) || other.triggeredDirection == triggeredDirection)&&(identical(other.triggeredPrice, triggeredPrice) || other.triggeredPrice == triggeredPrice)&&(identical(other.triggeredBase, triggeredBase) || other.triggeredBase == triggeredBase)&&(identical(other.triggeredChange, triggeredChange) || other.triggeredChange == triggeredChange)&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.refChange, refChange) || other.refChange == refChange));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,stockCode,kind,status,expiryDays,targetPrice,percent,direction,refPrice,note,voidReason,createdAt,armedAt,expiresAt,triggeredAt,triggeredAsOf,triggeredDirection,triggeredPrice,triggeredBase,triggeredChange,quote,refChange]);
}

@override
String toString() {
    return 'PriceAlert(id: $id, stockCode: $stockCode, kind: $kind, status: $status, expiryDays: $expiryDays, targetPrice: $targetPrice, percent: $percent, direction: $direction, refPrice: $refPrice, note: $note, voidReason: $voidReason, createdAt: $createdAt, armedAt: $armedAt, expiresAt: $expiresAt, triggeredAt: $triggeredAt, triggeredAsOf: $triggeredAsOf, triggeredDirection: $triggeredDirection, triggeredPrice: $triggeredPrice, triggeredBase: $triggeredBase, triggeredChange: $triggeredChange, quote: $quote, refChange: $refChange)';
}


}

/// @nodoc
abstract mixin class _$PriceAlertCopyWith<$Res> implements $PriceAlertCopyWith<$Res> {
  factory _$PriceAlertCopyWith(_PriceAlert value, $Res Function(_PriceAlert) _then) = __$PriceAlertCopyWithImpl;
@override @useResult
$Res call({
 String id, String stockCode, PriceAlertKind kind, PriceAlertStatus status, int expiryDays, int? targetPrice, double? percent, PriceAlertDirection? direction, int? refPrice, String? note, String? voidReason, DateTime? createdAt, DateTime? armedAt, DateTime? expiresAt, DateTime? triggeredAt, DateTime? triggeredAsOf, PriceAlertDirection? triggeredDirection, double? triggeredPrice, double? triggeredBase, double? triggeredChange, PriceAlertQuote? quote, double? refChange
});


@override $PriceAlertQuoteCopyWith<$Res>? get quote;

}
/// @nodoc
class __$PriceAlertCopyWithImpl<$Res>
    implements _$PriceAlertCopyWith<$Res> {
  __$PriceAlertCopyWithImpl(this._self, this._then);

  final _PriceAlert _self;
  final $Res Function(_PriceAlert) _then;

/// Create a copy of PriceAlert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stockCode = null,Object? kind = null,Object? status = null,Object? expiryDays = null,Object? targetPrice = freezed,Object? percent = freezed,Object? direction = freezed,Object? refPrice = freezed,Object? note = freezed,Object? voidReason = freezed,Object? createdAt = freezed,Object? armedAt = freezed,Object? expiresAt = freezed,Object? triggeredAt = freezed,Object? triggeredAsOf = freezed,Object? triggeredDirection = freezed,Object? triggeredPrice = freezed,Object? triggeredBase = freezed,Object? triggeredChange = freezed,Object? quote = freezed,Object? refChange = freezed,}) {
  return _then(_PriceAlert(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stockCode: null == stockCode ? _self.stockCode : stockCode // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PriceAlertKind,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PriceAlertStatus,expiryDays: null == expiryDays ? _self.expiryDays : expiryDays // ignore: cast_nullable_to_non_nullable
as int,targetPrice: freezed == targetPrice ? _self.targetPrice : targetPrice // ignore: cast_nullable_to_non_nullable
as int?,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double?,direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as PriceAlertDirection?,refPrice: freezed == refPrice ? _self.refPrice : refPrice // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,voidReason: freezed == voidReason ? _self.voidReason : voidReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,armedAt: freezed == armedAt ? _self.armedAt : armedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,triggeredAt: freezed == triggeredAt ? _self.triggeredAt : triggeredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,triggeredAsOf: freezed == triggeredAsOf ? _self.triggeredAsOf : triggeredAsOf // ignore: cast_nullable_to_non_nullable
as DateTime?,triggeredDirection: freezed == triggeredDirection ? _self.triggeredDirection : triggeredDirection // ignore: cast_nullable_to_non_nullable
as PriceAlertDirection?,triggeredPrice: freezed == triggeredPrice ? _self.triggeredPrice : triggeredPrice // ignore: cast_nullable_to_non_nullable
as double?,triggeredBase: freezed == triggeredBase ? _self.triggeredBase : triggeredBase // ignore: cast_nullable_to_non_nullable
as double?,triggeredChange: freezed == triggeredChange ? _self.triggeredChange : triggeredChange // ignore: cast_nullable_to_non_nullable
as double?,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as PriceAlertQuote?,refChange: freezed == refChange ? _self.refChange : refChange // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of PriceAlert
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceAlertQuoteCopyWith<$Res>? get quote {
    if (_self.quote == null) {
    return null;
  }

  return $PriceAlertQuoteCopyWith<$Res>(_self.quote!, (value) {
    return _then(_self.copyWith(quote: value));
  });
}
}

/// @nodoc
mixin _$PriceAlertDraft {

 String get stockCode; PriceAlertKind get kind; int? get targetPrice; double? get percent; PriceAlertDirection get direction; int? get refPrice; int? get expiryDays; String get note;
/// Create a copy of PriceAlertDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceAlertDraftCopyWith<PriceAlertDraft> get copyWith => _$PriceAlertDraftCopyWithImpl<PriceAlertDraft>(this as PriceAlertDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PriceAlertDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceAlertDraft&&(identical(other.stockCode, _this.stockCode) || other.stockCode == _this.stockCode)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.targetPrice, _this.targetPrice) || other.targetPrice == _this.targetPrice)&&(identical(other.percent, _this.percent) || other.percent == _this.percent)&&(identical(other.direction, _this.direction) || other.direction == _this.direction)&&(identical(other.refPrice, _this.refPrice) || other.refPrice == _this.refPrice)&&(identical(other.expiryDays, _this.expiryDays) || other.expiryDays == _this.expiryDays)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as PriceAlertDraft;
  return Object.hash(runtimeType,_this.stockCode,_this.kind,_this.targetPrice,_this.percent,_this.direction,_this.refPrice,_this.expiryDays,_this.note);
}

@override
String toString() {
  final _this = this as PriceAlertDraft;
  return 'PriceAlertDraft(stockCode: ${_this.stockCode}, kind: ${_this.kind}, targetPrice: ${_this.targetPrice}, percent: ${_this.percent}, direction: ${_this.direction}, refPrice: ${_this.refPrice}, expiryDays: ${_this.expiryDays}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $PriceAlertDraftCopyWith<$Res>  {
  factory $PriceAlertDraftCopyWith(PriceAlertDraft value, $Res Function(PriceAlertDraft) _then) = _$PriceAlertDraftCopyWithImpl;
@useResult
$Res call({
 String stockCode, PriceAlertKind kind, int? targetPrice, double? percent, PriceAlertDirection direction, int? refPrice, int? expiryDays, String note
});




}
/// @nodoc
class _$PriceAlertDraftCopyWithImpl<$Res>
    implements $PriceAlertDraftCopyWith<$Res> {
  _$PriceAlertDraftCopyWithImpl(this._self, this._then);

  final PriceAlertDraft _self;
  final $Res Function(PriceAlertDraft) _then;

/// Create a copy of PriceAlertDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stockCode = null,Object? kind = null,Object? targetPrice = freezed,Object? percent = freezed,Object? direction = null,Object? refPrice = freezed,Object? expiryDays = freezed,Object? note = null,}) {
  return _then(PriceAlertDraft(
stockCode: null == stockCode ? _self.stockCode : stockCode // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PriceAlertKind,targetPrice: freezed == targetPrice ? _self.targetPrice : targetPrice // ignore: cast_nullable_to_non_nullable
as int?,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double?,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as PriceAlertDirection,refPrice: freezed == refPrice ? _self.refPrice : refPrice // ignore: cast_nullable_to_non_nullable
as int?,expiryDays: freezed == expiryDays ? _self.expiryDays : expiryDays // ignore: cast_nullable_to_non_nullable
as int?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PriceAlertDraft].
extension PriceAlertDraftPatterns on PriceAlertDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceAlertDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceAlertDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceAlertDraft value)  $default,){
final _that = this;
switch (_that) {
case _PriceAlertDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceAlertDraft value)?  $default,){
final _that = this;
switch (_that) {
case _PriceAlertDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String stockCode,  PriceAlertKind kind,  int? targetPrice,  double? percent,  PriceAlertDirection direction,  int? refPrice,  int? expiryDays,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceAlertDraft() when $default != null:
return $default(_that.stockCode,_that.kind,_that.targetPrice,_that.percent,_that.direction,_that.refPrice,_that.expiryDays,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String stockCode,  PriceAlertKind kind,  int? targetPrice,  double? percent,  PriceAlertDirection direction,  int? refPrice,  int? expiryDays,  String note)  $default,) {final _that = this;
switch (_that) {
case _PriceAlertDraft():
return $default(_that.stockCode,_that.kind,_that.targetPrice,_that.percent,_that.direction,_that.refPrice,_that.expiryDays,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String stockCode,  PriceAlertKind kind,  int? targetPrice,  double? percent,  PriceAlertDirection direction,  int? refPrice,  int? expiryDays,  String note)?  $default,) {final _that = this;
switch (_that) {
case _PriceAlertDraft() when $default != null:
return $default(_that.stockCode,_that.kind,_that.targetPrice,_that.percent,_that.direction,_that.refPrice,_that.expiryDays,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _PriceAlertDraft extends PriceAlertDraft {
  const _PriceAlertDraft({required this.stockCode, this.kind = PriceAlertKind.priceAbove, this.targetPrice, this.percent, this.direction = PriceAlertDirection.both, this.refPrice, this.expiryDays, this.note = ''}): super._();
  

@override final  String stockCode;
@override@JsonKey() final  PriceAlertKind kind;
@override final  int? targetPrice;
@override final  double? percent;
@override@JsonKey() final  PriceAlertDirection direction;
@override final  int? refPrice;
@override final  int? expiryDays;
@override@JsonKey() final  String note;

/// Create a copy of PriceAlertDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceAlertDraftCopyWith<_PriceAlertDraft> get copyWith => __$PriceAlertDraftCopyWithImpl<_PriceAlertDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceAlertDraft&&(identical(other.stockCode, stockCode) || other.stockCode == stockCode)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.targetPrice, targetPrice) || other.targetPrice == targetPrice)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.refPrice, refPrice) || other.refPrice == refPrice)&&(identical(other.expiryDays, expiryDays) || other.expiryDays == expiryDays)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stockCode,kind,targetPrice,percent,direction,refPrice,expiryDays,note);
}

@override
String toString() {
    return 'PriceAlertDraft(stockCode: $stockCode, kind: $kind, targetPrice: $targetPrice, percent: $percent, direction: $direction, refPrice: $refPrice, expiryDays: $expiryDays, note: $note)';
}


}

/// @nodoc
abstract mixin class _$PriceAlertDraftCopyWith<$Res> implements $PriceAlertDraftCopyWith<$Res> {
  factory _$PriceAlertDraftCopyWith(_PriceAlertDraft value, $Res Function(_PriceAlertDraft) _then) = __$PriceAlertDraftCopyWithImpl;
@override @useResult
$Res call({
 String stockCode, PriceAlertKind kind, int? targetPrice, double? percent, PriceAlertDirection direction, int? refPrice, int? expiryDays, String note
});




}
/// @nodoc
class __$PriceAlertDraftCopyWithImpl<$Res>
    implements _$PriceAlertDraftCopyWith<$Res> {
  __$PriceAlertDraftCopyWithImpl(this._self, this._then);

  final _PriceAlertDraft _self;
  final $Res Function(_PriceAlertDraft) _then;

/// Create a copy of PriceAlertDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stockCode = null,Object? kind = null,Object? targetPrice = freezed,Object? percent = freezed,Object? direction = null,Object? refPrice = freezed,Object? expiryDays = freezed,Object? note = null,}) {
  return _then(_PriceAlertDraft(
stockCode: null == stockCode ? _self.stockCode : stockCode // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PriceAlertKind,targetPrice: freezed == targetPrice ? _self.targetPrice : targetPrice // ignore: cast_nullable_to_non_nullable
as int?,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double?,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as PriceAlertDirection,refPrice: freezed == refPrice ? _self.refPrice : refPrice // ignore: cast_nullable_to_non_nullable
as int?,expiryDays: freezed == expiryDays ? _self.expiryDays : expiryDays // ignore: cast_nullable_to_non_nullable
as int?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$PriceAlertConfig {

 bool get enabled; int get maxActive; int get maxPerStock; int get maxStocks; List<int> get expiryDays; int? get defaultExpiry; List<String> get excluded; int get activeCount; int get stockCount; bool get canCreate;
/// Create a copy of PriceAlertConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceAlertConfigCopyWith<PriceAlertConfig> get copyWith => _$PriceAlertConfigCopyWithImpl<PriceAlertConfig>(this as PriceAlertConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PriceAlertConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceAlertConfig&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.maxActive, _this.maxActive) || other.maxActive == _this.maxActive)&&(identical(other.maxPerStock, _this.maxPerStock) || other.maxPerStock == _this.maxPerStock)&&(identical(other.maxStocks, _this.maxStocks) || other.maxStocks == _this.maxStocks)&&const DeepCollectionEquality().equals(other.expiryDays, _this.expiryDays)&&(identical(other.defaultExpiry, _this.defaultExpiry) || other.defaultExpiry == _this.defaultExpiry)&&const DeepCollectionEquality().equals(other.excluded, _this.excluded)&&(identical(other.activeCount, _this.activeCount) || other.activeCount == _this.activeCount)&&(identical(other.stockCount, _this.stockCount) || other.stockCount == _this.stockCount)&&(identical(other.canCreate, _this.canCreate) || other.canCreate == _this.canCreate));
}


@override
int get hashCode {
  final _this = this as PriceAlertConfig;
  return Object.hash(runtimeType,_this.enabled,_this.maxActive,_this.maxPerStock,_this.maxStocks,const DeepCollectionEquality().hash(_this.expiryDays),_this.defaultExpiry,const DeepCollectionEquality().hash(_this.excluded),_this.activeCount,_this.stockCount,_this.canCreate);
}

@override
String toString() {
  final _this = this as PriceAlertConfig;
  return 'PriceAlertConfig(enabled: ${_this.enabled}, maxActive: ${_this.maxActive}, maxPerStock: ${_this.maxPerStock}, maxStocks: ${_this.maxStocks}, expiryDays: ${_this.expiryDays}, defaultExpiry: ${_this.defaultExpiry}, excluded: ${_this.excluded}, activeCount: ${_this.activeCount}, stockCount: ${_this.stockCount}, canCreate: ${_this.canCreate})';
}


}

/// @nodoc
abstract mixin class $PriceAlertConfigCopyWith<$Res>  {
  factory $PriceAlertConfigCopyWith(PriceAlertConfig value, $Res Function(PriceAlertConfig) _then) = _$PriceAlertConfigCopyWithImpl;
@useResult
$Res call({
 bool enabled, int maxActive, int maxPerStock, int maxStocks, List<int> expiryDays, int? defaultExpiry, List<String> excluded, int activeCount, int stockCount, bool canCreate
});




}
/// @nodoc
class _$PriceAlertConfigCopyWithImpl<$Res>
    implements $PriceAlertConfigCopyWith<$Res> {
  _$PriceAlertConfigCopyWithImpl(this._self, this._then);

  final PriceAlertConfig _self;
  final $Res Function(PriceAlertConfig) _then;

/// Create a copy of PriceAlertConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? maxActive = null,Object? maxPerStock = null,Object? maxStocks = null,Object? expiryDays = null,Object? defaultExpiry = freezed,Object? excluded = null,Object? activeCount = null,Object? stockCount = null,Object? canCreate = null,}) {
  return _then(PriceAlertConfig(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,maxActive: null == maxActive ? _self.maxActive : maxActive // ignore: cast_nullable_to_non_nullable
as int,maxPerStock: null == maxPerStock ? _self.maxPerStock : maxPerStock // ignore: cast_nullable_to_non_nullable
as int,maxStocks: null == maxStocks ? _self.maxStocks : maxStocks // ignore: cast_nullable_to_non_nullable
as int,expiryDays: null == expiryDays ? _self.expiryDays : expiryDays // ignore: cast_nullable_to_non_nullable
as List<int>,defaultExpiry: freezed == defaultExpiry ? _self.defaultExpiry : defaultExpiry // ignore: cast_nullable_to_non_nullable
as int?,excluded: null == excluded ? _self.excluded : excluded // ignore: cast_nullable_to_non_nullable
as List<String>,activeCount: null == activeCount ? _self.activeCount : activeCount // ignore: cast_nullable_to_non_nullable
as int,stockCount: null == stockCount ? _self.stockCount : stockCount // ignore: cast_nullable_to_non_nullable
as int,canCreate: null == canCreate ? _self.canCreate : canCreate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PriceAlertConfig].
extension PriceAlertConfigPatterns on PriceAlertConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceAlertConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceAlertConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceAlertConfig value)  $default,){
final _that = this;
switch (_that) {
case _PriceAlertConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceAlertConfig value)?  $default,){
final _that = this;
switch (_that) {
case _PriceAlertConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  int maxActive,  int maxPerStock,  int maxStocks,  List<int> expiryDays,  int? defaultExpiry,  List<String> excluded,  int activeCount,  int stockCount,  bool canCreate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceAlertConfig() when $default != null:
return $default(_that.enabled,_that.maxActive,_that.maxPerStock,_that.maxStocks,_that.expiryDays,_that.defaultExpiry,_that.excluded,_that.activeCount,_that.stockCount,_that.canCreate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  int maxActive,  int maxPerStock,  int maxStocks,  List<int> expiryDays,  int? defaultExpiry,  List<String> excluded,  int activeCount,  int stockCount,  bool canCreate)  $default,) {final _that = this;
switch (_that) {
case _PriceAlertConfig():
return $default(_that.enabled,_that.maxActive,_that.maxPerStock,_that.maxStocks,_that.expiryDays,_that.defaultExpiry,_that.excluded,_that.activeCount,_that.stockCount,_that.canCreate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  int maxActive,  int maxPerStock,  int maxStocks,  List<int> expiryDays,  int? defaultExpiry,  List<String> excluded,  int activeCount,  int stockCount,  bool canCreate)?  $default,) {final _that = this;
switch (_that) {
case _PriceAlertConfig() when $default != null:
return $default(_that.enabled,_that.maxActive,_that.maxPerStock,_that.maxStocks,_that.expiryDays,_that.defaultExpiry,_that.excluded,_that.activeCount,_that.stockCount,_that.canCreate);case _:
  return null;

}
}

}

/// @nodoc


class _PriceAlertConfig extends PriceAlertConfig {
  const _PriceAlertConfig({this.enabled = false, this.maxActive = 0, this.maxPerStock = 0, this.maxStocks = 0,  List<int> expiryDays = const <int>[], this.defaultExpiry,  List<String> excluded = const <String>[], this.activeCount = 0, this.stockCount = 0, this.canCreate = false}): _expiryDays = expiryDays,_excluded = excluded,super._();
  

@override@JsonKey() final  bool enabled;
@override@JsonKey() final  int maxActive;
@override@JsonKey() final  int maxPerStock;
@override@JsonKey() final  int maxStocks;
 final  List<int> _expiryDays;
@override@JsonKey() List<int> get expiryDays {
  if (_expiryDays is EqualUnmodifiableListView) return _expiryDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expiryDays);
}

@override final  int? defaultExpiry;
 final  List<String> _excluded;
@override@JsonKey() List<String> get excluded {
  if (_excluded is EqualUnmodifiableListView) return _excluded;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_excluded);
}

@override@JsonKey() final  int activeCount;
@override@JsonKey() final  int stockCount;
@override@JsonKey() final  bool canCreate;

/// Create a copy of PriceAlertConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceAlertConfigCopyWith<_PriceAlertConfig> get copyWith => __$PriceAlertConfigCopyWithImpl<_PriceAlertConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceAlertConfig&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.maxActive, maxActive) || other.maxActive == maxActive)&&(identical(other.maxPerStock, maxPerStock) || other.maxPerStock == maxPerStock)&&(identical(other.maxStocks, maxStocks) || other.maxStocks == maxStocks)&&const DeepCollectionEquality().equals(other.expiryDays, _expiryDays)&&(identical(other.defaultExpiry, defaultExpiry) || other.defaultExpiry == defaultExpiry)&&const DeepCollectionEquality().equals(other.excluded, _excluded)&&(identical(other.activeCount, activeCount) || other.activeCount == activeCount)&&(identical(other.stockCount, stockCount) || other.stockCount == stockCount)&&(identical(other.canCreate, canCreate) || other.canCreate == canCreate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled,maxActive,maxPerStock,maxStocks,const DeepCollectionEquality().hash(_expiryDays),defaultExpiry,const DeepCollectionEquality().hash(_excluded),activeCount,stockCount,canCreate);
}

@override
String toString() {
    return 'PriceAlertConfig(enabled: $enabled, maxActive: $maxActive, maxPerStock: $maxPerStock, maxStocks: $maxStocks, expiryDays: $expiryDays, defaultExpiry: $defaultExpiry, excluded: $excluded, activeCount: $activeCount, stockCount: $stockCount, canCreate: $canCreate)';
}


}

/// @nodoc
abstract mixin class _$PriceAlertConfigCopyWith<$Res> implements $PriceAlertConfigCopyWith<$Res> {
  factory _$PriceAlertConfigCopyWith(_PriceAlertConfig value, $Res Function(_PriceAlertConfig) _then) = __$PriceAlertConfigCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, int maxActive, int maxPerStock, int maxStocks, List<int> expiryDays, int? defaultExpiry, List<String> excluded, int activeCount, int stockCount, bool canCreate
});




}
/// @nodoc
class __$PriceAlertConfigCopyWithImpl<$Res>
    implements _$PriceAlertConfigCopyWith<$Res> {
  __$PriceAlertConfigCopyWithImpl(this._self, this._then);

  final _PriceAlertConfig _self;
  final $Res Function(_PriceAlertConfig) _then;

/// Create a copy of PriceAlertConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? maxActive = null,Object? maxPerStock = null,Object? maxStocks = null,Object? expiryDays = null,Object? defaultExpiry = freezed,Object? excluded = null,Object? activeCount = null,Object? stockCount = null,Object? canCreate = null,}) {
  return _then(_PriceAlertConfig(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,maxActive: null == maxActive ? _self.maxActive : maxActive // ignore: cast_nullable_to_non_nullable
as int,maxPerStock: null == maxPerStock ? _self.maxPerStock : maxPerStock // ignore: cast_nullable_to_non_nullable
as int,maxStocks: null == maxStocks ? _self.maxStocks : maxStocks // ignore: cast_nullable_to_non_nullable
as int,expiryDays: null == expiryDays ? _self._expiryDays : expiryDays // ignore: cast_nullable_to_non_nullable
as List<int>,defaultExpiry: freezed == defaultExpiry ? _self.defaultExpiry : defaultExpiry // ignore: cast_nullable_to_non_nullable
as int?,excluded: null == excluded ? _self._excluded : excluded // ignore: cast_nullable_to_non_nullable
as List<String>,activeCount: null == activeCount ? _self.activeCount : activeCount // ignore: cast_nullable_to_non_nullable
as int,stockCount: null == stockCount ? _self.stockCount : stockCount // ignore: cast_nullable_to_non_nullable
as int,canCreate: null == canCreate ? _self.canCreate : canCreate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
