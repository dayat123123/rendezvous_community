// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_idea.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PostIdea {

 String get stockCode; IdeaDirection get direction; int get horizonDays; IdeaStatus get status; int? get targetPrice; int? get stopPrice; String? get voidReason; DateTime? get entryDate; double? get entryPrice; int get daysUsed; double? get lastClose; DateTime? get lastCloseDate; double? get lastChangePct; DateTime? get resolvedDate; double? get resultPrice; double? get changePct; bool get closeRequested; bool get isFollowing; int? get followerCount; bool get canFollow; bool get canClose; DateTime? get createdAt;
/// Create a copy of PostIdea
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostIdeaCopyWith<PostIdea> get copyWith => _$PostIdeaCopyWithImpl<PostIdea>(this as PostIdea, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PostIdea;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostIdea&&(identical(other.stockCode, _this.stockCode) || other.stockCode == _this.stockCode)&&(identical(other.direction, _this.direction) || other.direction == _this.direction)&&(identical(other.horizonDays, _this.horizonDays) || other.horizonDays == _this.horizonDays)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.targetPrice, _this.targetPrice) || other.targetPrice == _this.targetPrice)&&(identical(other.stopPrice, _this.stopPrice) || other.stopPrice == _this.stopPrice)&&(identical(other.voidReason, _this.voidReason) || other.voidReason == _this.voidReason)&&(identical(other.entryDate, _this.entryDate) || other.entryDate == _this.entryDate)&&(identical(other.entryPrice, _this.entryPrice) || other.entryPrice == _this.entryPrice)&&(identical(other.daysUsed, _this.daysUsed) || other.daysUsed == _this.daysUsed)&&(identical(other.lastClose, _this.lastClose) || other.lastClose == _this.lastClose)&&(identical(other.lastCloseDate, _this.lastCloseDate) || other.lastCloseDate == _this.lastCloseDate)&&(identical(other.lastChangePct, _this.lastChangePct) || other.lastChangePct == _this.lastChangePct)&&(identical(other.resolvedDate, _this.resolvedDate) || other.resolvedDate == _this.resolvedDate)&&(identical(other.resultPrice, _this.resultPrice) || other.resultPrice == _this.resultPrice)&&(identical(other.changePct, _this.changePct) || other.changePct == _this.changePct)&&(identical(other.closeRequested, _this.closeRequested) || other.closeRequested == _this.closeRequested)&&(identical(other.isFollowing, _this.isFollowing) || other.isFollowing == _this.isFollowing)&&(identical(other.followerCount, _this.followerCount) || other.followerCount == _this.followerCount)&&(identical(other.canFollow, _this.canFollow) || other.canFollow == _this.canFollow)&&(identical(other.canClose, _this.canClose) || other.canClose == _this.canClose)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as PostIdea;
  return Object.hashAll([runtimeType,_this.stockCode,_this.direction,_this.horizonDays,_this.status,_this.targetPrice,_this.stopPrice,_this.voidReason,_this.entryDate,_this.entryPrice,_this.daysUsed,_this.lastClose,_this.lastCloseDate,_this.lastChangePct,_this.resolvedDate,_this.resultPrice,_this.changePct,_this.closeRequested,_this.isFollowing,_this.followerCount,_this.canFollow,_this.canClose,_this.createdAt]);
}

@override
String toString() {
  final _this = this as PostIdea;
  return 'PostIdea(stockCode: ${_this.stockCode}, direction: ${_this.direction}, horizonDays: ${_this.horizonDays}, status: ${_this.status}, targetPrice: ${_this.targetPrice}, stopPrice: ${_this.stopPrice}, voidReason: ${_this.voidReason}, entryDate: ${_this.entryDate}, entryPrice: ${_this.entryPrice}, daysUsed: ${_this.daysUsed}, lastClose: ${_this.lastClose}, lastCloseDate: ${_this.lastCloseDate}, lastChangePct: ${_this.lastChangePct}, resolvedDate: ${_this.resolvedDate}, resultPrice: ${_this.resultPrice}, changePct: ${_this.changePct}, closeRequested: ${_this.closeRequested}, isFollowing: ${_this.isFollowing}, followerCount: ${_this.followerCount}, canFollow: ${_this.canFollow}, canClose: ${_this.canClose}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $PostIdeaCopyWith<$Res>  {
  factory $PostIdeaCopyWith(PostIdea value, $Res Function(PostIdea) _then) = _$PostIdeaCopyWithImpl;
@useResult
$Res call({
 String stockCode, IdeaDirection direction, int horizonDays, IdeaStatus status, int? targetPrice, int? stopPrice, String? voidReason, DateTime? entryDate, double? entryPrice, int daysUsed, double? lastClose, DateTime? lastCloseDate, double? lastChangePct, DateTime? resolvedDate, double? resultPrice, double? changePct, bool closeRequested, bool isFollowing, int? followerCount, bool canFollow, bool canClose, DateTime? createdAt
});




}
/// @nodoc
class _$PostIdeaCopyWithImpl<$Res>
    implements $PostIdeaCopyWith<$Res> {
  _$PostIdeaCopyWithImpl(this._self, this._then);

  final PostIdea _self;
  final $Res Function(PostIdea) _then;

/// Create a copy of PostIdea
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stockCode = null,Object? direction = null,Object? horizonDays = null,Object? status = null,Object? targetPrice = freezed,Object? stopPrice = freezed,Object? voidReason = freezed,Object? entryDate = freezed,Object? entryPrice = freezed,Object? daysUsed = null,Object? lastClose = freezed,Object? lastCloseDate = freezed,Object? lastChangePct = freezed,Object? resolvedDate = freezed,Object? resultPrice = freezed,Object? changePct = freezed,Object? closeRequested = null,Object? isFollowing = null,Object? followerCount = freezed,Object? canFollow = null,Object? canClose = null,Object? createdAt = freezed,}) {
  return _then(PostIdea(
stockCode: null == stockCode ? _self.stockCode : stockCode // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as IdeaDirection,horizonDays: null == horizonDays ? _self.horizonDays : horizonDays // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IdeaStatus,targetPrice: freezed == targetPrice ? _self.targetPrice : targetPrice // ignore: cast_nullable_to_non_nullable
as int?,stopPrice: freezed == stopPrice ? _self.stopPrice : stopPrice // ignore: cast_nullable_to_non_nullable
as int?,voidReason: freezed == voidReason ? _self.voidReason : voidReason // ignore: cast_nullable_to_non_nullable
as String?,entryDate: freezed == entryDate ? _self.entryDate : entryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,entryPrice: freezed == entryPrice ? _self.entryPrice : entryPrice // ignore: cast_nullable_to_non_nullable
as double?,daysUsed: null == daysUsed ? _self.daysUsed : daysUsed // ignore: cast_nullable_to_non_nullable
as int,lastClose: freezed == lastClose ? _self.lastClose : lastClose // ignore: cast_nullable_to_non_nullable
as double?,lastCloseDate: freezed == lastCloseDate ? _self.lastCloseDate : lastCloseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,lastChangePct: freezed == lastChangePct ? _self.lastChangePct : lastChangePct // ignore: cast_nullable_to_non_nullable
as double?,resolvedDate: freezed == resolvedDate ? _self.resolvedDate : resolvedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,resultPrice: freezed == resultPrice ? _self.resultPrice : resultPrice // ignore: cast_nullable_to_non_nullable
as double?,changePct: freezed == changePct ? _self.changePct : changePct // ignore: cast_nullable_to_non_nullable
as double?,closeRequested: null == closeRequested ? _self.closeRequested : closeRequested // ignore: cast_nullable_to_non_nullable
as bool,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,followerCount: freezed == followerCount ? _self.followerCount : followerCount // ignore: cast_nullable_to_non_nullable
as int?,canFollow: null == canFollow ? _self.canFollow : canFollow // ignore: cast_nullable_to_non_nullable
as bool,canClose: null == canClose ? _self.canClose : canClose // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PostIdea].
extension PostIdeaPatterns on PostIdea {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostIdea value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostIdea() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostIdea value)  $default,){
final _that = this;
switch (_that) {
case _PostIdea():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostIdea value)?  $default,){
final _that = this;
switch (_that) {
case _PostIdea() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String stockCode,  IdeaDirection direction,  int horizonDays,  IdeaStatus status,  int? targetPrice,  int? stopPrice,  String? voidReason,  DateTime? entryDate,  double? entryPrice,  int daysUsed,  double? lastClose,  DateTime? lastCloseDate,  double? lastChangePct,  DateTime? resolvedDate,  double? resultPrice,  double? changePct,  bool closeRequested,  bool isFollowing,  int? followerCount,  bool canFollow,  bool canClose,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostIdea() when $default != null:
return $default(_that.stockCode,_that.direction,_that.horizonDays,_that.status,_that.targetPrice,_that.stopPrice,_that.voidReason,_that.entryDate,_that.entryPrice,_that.daysUsed,_that.lastClose,_that.lastCloseDate,_that.lastChangePct,_that.resolvedDate,_that.resultPrice,_that.changePct,_that.closeRequested,_that.isFollowing,_that.followerCount,_that.canFollow,_that.canClose,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String stockCode,  IdeaDirection direction,  int horizonDays,  IdeaStatus status,  int? targetPrice,  int? stopPrice,  String? voidReason,  DateTime? entryDate,  double? entryPrice,  int daysUsed,  double? lastClose,  DateTime? lastCloseDate,  double? lastChangePct,  DateTime? resolvedDate,  double? resultPrice,  double? changePct,  bool closeRequested,  bool isFollowing,  int? followerCount,  bool canFollow,  bool canClose,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _PostIdea():
return $default(_that.stockCode,_that.direction,_that.horizonDays,_that.status,_that.targetPrice,_that.stopPrice,_that.voidReason,_that.entryDate,_that.entryPrice,_that.daysUsed,_that.lastClose,_that.lastCloseDate,_that.lastChangePct,_that.resolvedDate,_that.resultPrice,_that.changePct,_that.closeRequested,_that.isFollowing,_that.followerCount,_that.canFollow,_that.canClose,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String stockCode,  IdeaDirection direction,  int horizonDays,  IdeaStatus status,  int? targetPrice,  int? stopPrice,  String? voidReason,  DateTime? entryDate,  double? entryPrice,  int daysUsed,  double? lastClose,  DateTime? lastCloseDate,  double? lastChangePct,  DateTime? resolvedDate,  double? resultPrice,  double? changePct,  bool closeRequested,  bool isFollowing,  int? followerCount,  bool canFollow,  bool canClose,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PostIdea() when $default != null:
return $default(_that.stockCode,_that.direction,_that.horizonDays,_that.status,_that.targetPrice,_that.stopPrice,_that.voidReason,_that.entryDate,_that.entryPrice,_that.daysUsed,_that.lastClose,_that.lastCloseDate,_that.lastChangePct,_that.resolvedDate,_that.resultPrice,_that.changePct,_that.closeRequested,_that.isFollowing,_that.followerCount,_that.canFollow,_that.canClose,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _PostIdea implements PostIdea {
  const _PostIdea({required this.stockCode, required this.direction, required this.horizonDays, required this.status, this.targetPrice, this.stopPrice, this.voidReason, this.entryDate, this.entryPrice, this.daysUsed = 0, this.lastClose, this.lastCloseDate, this.lastChangePct, this.resolvedDate, this.resultPrice, this.changePct, this.closeRequested = false, this.isFollowing = false, this.followerCount, this.canFollow = false, this.canClose = false, this.createdAt});
  

@override final  String stockCode;
@override final  IdeaDirection direction;
@override final  int horizonDays;
@override final  IdeaStatus status;
@override final  int? targetPrice;
@override final  int? stopPrice;
@override final  String? voidReason;
@override final  DateTime? entryDate;
@override final  double? entryPrice;
@override@JsonKey() final  int daysUsed;
@override final  double? lastClose;
@override final  DateTime? lastCloseDate;
@override final  double? lastChangePct;
@override final  DateTime? resolvedDate;
@override final  double? resultPrice;
@override final  double? changePct;
@override@JsonKey() final  bool closeRequested;
@override@JsonKey() final  bool isFollowing;
@override final  int? followerCount;
@override@JsonKey() final  bool canFollow;
@override@JsonKey() final  bool canClose;
@override final  DateTime? createdAt;

/// Create a copy of PostIdea
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostIdeaCopyWith<_PostIdea> get copyWith => __$PostIdeaCopyWithImpl<_PostIdea>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostIdea&&(identical(other.stockCode, stockCode) || other.stockCode == stockCode)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.horizonDays, horizonDays) || other.horizonDays == horizonDays)&&(identical(other.status, status) || other.status == status)&&(identical(other.targetPrice, targetPrice) || other.targetPrice == targetPrice)&&(identical(other.stopPrice, stopPrice) || other.stopPrice == stopPrice)&&(identical(other.voidReason, voidReason) || other.voidReason == voidReason)&&(identical(other.entryDate, entryDate) || other.entryDate == entryDate)&&(identical(other.entryPrice, entryPrice) || other.entryPrice == entryPrice)&&(identical(other.daysUsed, daysUsed) || other.daysUsed == daysUsed)&&(identical(other.lastClose, lastClose) || other.lastClose == lastClose)&&(identical(other.lastCloseDate, lastCloseDate) || other.lastCloseDate == lastCloseDate)&&(identical(other.lastChangePct, lastChangePct) || other.lastChangePct == lastChangePct)&&(identical(other.resolvedDate, resolvedDate) || other.resolvedDate == resolvedDate)&&(identical(other.resultPrice, resultPrice) || other.resultPrice == resultPrice)&&(identical(other.changePct, changePct) || other.changePct == changePct)&&(identical(other.closeRequested, closeRequested) || other.closeRequested == closeRequested)&&(identical(other.isFollowing, isFollowing) || other.isFollowing == isFollowing)&&(identical(other.followerCount, followerCount) || other.followerCount == followerCount)&&(identical(other.canFollow, canFollow) || other.canFollow == canFollow)&&(identical(other.canClose, canClose) || other.canClose == canClose)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,stockCode,direction,horizonDays,status,targetPrice,stopPrice,voidReason,entryDate,entryPrice,daysUsed,lastClose,lastCloseDate,lastChangePct,resolvedDate,resultPrice,changePct,closeRequested,isFollowing,followerCount,canFollow,canClose,createdAt]);
}

@override
String toString() {
    return 'PostIdea(stockCode: $stockCode, direction: $direction, horizonDays: $horizonDays, status: $status, targetPrice: $targetPrice, stopPrice: $stopPrice, voidReason: $voidReason, entryDate: $entryDate, entryPrice: $entryPrice, daysUsed: $daysUsed, lastClose: $lastClose, lastCloseDate: $lastCloseDate, lastChangePct: $lastChangePct, resolvedDate: $resolvedDate, resultPrice: $resultPrice, changePct: $changePct, closeRequested: $closeRequested, isFollowing: $isFollowing, followerCount: $followerCount, canFollow: $canFollow, canClose: $canClose, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PostIdeaCopyWith<$Res> implements $PostIdeaCopyWith<$Res> {
  factory _$PostIdeaCopyWith(_PostIdea value, $Res Function(_PostIdea) _then) = __$PostIdeaCopyWithImpl;
@override @useResult
$Res call({
 String stockCode, IdeaDirection direction, int horizonDays, IdeaStatus status, int? targetPrice, int? stopPrice, String? voidReason, DateTime? entryDate, double? entryPrice, int daysUsed, double? lastClose, DateTime? lastCloseDate, double? lastChangePct, DateTime? resolvedDate, double? resultPrice, double? changePct, bool closeRequested, bool isFollowing, int? followerCount, bool canFollow, bool canClose, DateTime? createdAt
});




}
/// @nodoc
class __$PostIdeaCopyWithImpl<$Res>
    implements _$PostIdeaCopyWith<$Res> {
  __$PostIdeaCopyWithImpl(this._self, this._then);

  final _PostIdea _self;
  final $Res Function(_PostIdea) _then;

/// Create a copy of PostIdea
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stockCode = null,Object? direction = null,Object? horizonDays = null,Object? status = null,Object? targetPrice = freezed,Object? stopPrice = freezed,Object? voidReason = freezed,Object? entryDate = freezed,Object? entryPrice = freezed,Object? daysUsed = null,Object? lastClose = freezed,Object? lastCloseDate = freezed,Object? lastChangePct = freezed,Object? resolvedDate = freezed,Object? resultPrice = freezed,Object? changePct = freezed,Object? closeRequested = null,Object? isFollowing = null,Object? followerCount = freezed,Object? canFollow = null,Object? canClose = null,Object? createdAt = freezed,}) {
  return _then(_PostIdea(
stockCode: null == stockCode ? _self.stockCode : stockCode // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as IdeaDirection,horizonDays: null == horizonDays ? _self.horizonDays : horizonDays // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IdeaStatus,targetPrice: freezed == targetPrice ? _self.targetPrice : targetPrice // ignore: cast_nullable_to_non_nullable
as int?,stopPrice: freezed == stopPrice ? _self.stopPrice : stopPrice // ignore: cast_nullable_to_non_nullable
as int?,voidReason: freezed == voidReason ? _self.voidReason : voidReason // ignore: cast_nullable_to_non_nullable
as String?,entryDate: freezed == entryDate ? _self.entryDate : entryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,entryPrice: freezed == entryPrice ? _self.entryPrice : entryPrice // ignore: cast_nullable_to_non_nullable
as double?,daysUsed: null == daysUsed ? _self.daysUsed : daysUsed // ignore: cast_nullable_to_non_nullable
as int,lastClose: freezed == lastClose ? _self.lastClose : lastClose // ignore: cast_nullable_to_non_nullable
as double?,lastCloseDate: freezed == lastCloseDate ? _self.lastCloseDate : lastCloseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,lastChangePct: freezed == lastChangePct ? _self.lastChangePct : lastChangePct // ignore: cast_nullable_to_non_nullable
as double?,resolvedDate: freezed == resolvedDate ? _self.resolvedDate : resolvedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,resultPrice: freezed == resultPrice ? _self.resultPrice : resultPrice // ignore: cast_nullable_to_non_nullable
as double?,changePct: freezed == changePct ? _self.changePct : changePct // ignore: cast_nullable_to_non_nullable
as double?,closeRequested: null == closeRequested ? _self.closeRequested : closeRequested // ignore: cast_nullable_to_non_nullable
as bool,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,followerCount: freezed == followerCount ? _self.followerCount : followerCount // ignore: cast_nullable_to_non_nullable
as int?,canFollow: null == canFollow ? _self.canFollow : canFollow // ignore: cast_nullable_to_non_nullable
as bool,canClose: null == canClose ? _self.canClose : canClose // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$IdeaDraft {

 String get stockCode; IdeaDirection get direction; int get horizonDays; int? get targetPrice; int? get stopPrice;
/// Create a copy of IdeaDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IdeaDraftCopyWith<IdeaDraft> get copyWith => _$IdeaDraftCopyWithImpl<IdeaDraft>(this as IdeaDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as IdeaDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IdeaDraft&&(identical(other.stockCode, _this.stockCode) || other.stockCode == _this.stockCode)&&(identical(other.direction, _this.direction) || other.direction == _this.direction)&&(identical(other.horizonDays, _this.horizonDays) || other.horizonDays == _this.horizonDays)&&(identical(other.targetPrice, _this.targetPrice) || other.targetPrice == _this.targetPrice)&&(identical(other.stopPrice, _this.stopPrice) || other.stopPrice == _this.stopPrice));
}


@override
int get hashCode {
  final _this = this as IdeaDraft;
  return Object.hash(runtimeType,_this.stockCode,_this.direction,_this.horizonDays,_this.targetPrice,_this.stopPrice);
}

@override
String toString() {
  final _this = this as IdeaDraft;
  return 'IdeaDraft(stockCode: ${_this.stockCode}, direction: ${_this.direction}, horizonDays: ${_this.horizonDays}, targetPrice: ${_this.targetPrice}, stopPrice: ${_this.stopPrice})';
}


}

/// @nodoc
abstract mixin class $IdeaDraftCopyWith<$Res>  {
  factory $IdeaDraftCopyWith(IdeaDraft value, $Res Function(IdeaDraft) _then) = _$IdeaDraftCopyWithImpl;
@useResult
$Res call({
 String stockCode, IdeaDirection direction, int horizonDays, int? targetPrice, int? stopPrice
});




}
/// @nodoc
class _$IdeaDraftCopyWithImpl<$Res>
    implements $IdeaDraftCopyWith<$Res> {
  _$IdeaDraftCopyWithImpl(this._self, this._then);

  final IdeaDraft _self;
  final $Res Function(IdeaDraft) _then;

/// Create a copy of IdeaDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stockCode = null,Object? direction = null,Object? horizonDays = null,Object? targetPrice = freezed,Object? stopPrice = freezed,}) {
  return _then(IdeaDraft(
stockCode: null == stockCode ? _self.stockCode : stockCode // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as IdeaDirection,horizonDays: null == horizonDays ? _self.horizonDays : horizonDays // ignore: cast_nullable_to_non_nullable
as int,targetPrice: freezed == targetPrice ? _self.targetPrice : targetPrice // ignore: cast_nullable_to_non_nullable
as int?,stopPrice: freezed == stopPrice ? _self.stopPrice : stopPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [IdeaDraft].
extension IdeaDraftPatterns on IdeaDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IdeaDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IdeaDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IdeaDraft value)  $default,){
final _that = this;
switch (_that) {
case _IdeaDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IdeaDraft value)?  $default,){
final _that = this;
switch (_that) {
case _IdeaDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String stockCode,  IdeaDirection direction,  int horizonDays,  int? targetPrice,  int? stopPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IdeaDraft() when $default != null:
return $default(_that.stockCode,_that.direction,_that.horizonDays,_that.targetPrice,_that.stopPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String stockCode,  IdeaDirection direction,  int horizonDays,  int? targetPrice,  int? stopPrice)  $default,) {final _that = this;
switch (_that) {
case _IdeaDraft():
return $default(_that.stockCode,_that.direction,_that.horizonDays,_that.targetPrice,_that.stopPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String stockCode,  IdeaDirection direction,  int horizonDays,  int? targetPrice,  int? stopPrice)?  $default,) {final _that = this;
switch (_that) {
case _IdeaDraft() when $default != null:
return $default(_that.stockCode,_that.direction,_that.horizonDays,_that.targetPrice,_that.stopPrice);case _:
  return null;

}
}

}

/// @nodoc


class _IdeaDraft extends IdeaDraft {
  const _IdeaDraft({this.stockCode = '', this.direction = IdeaDirection.bullish, required this.horizonDays, this.targetPrice, this.stopPrice}): super._();
  

@override@JsonKey() final  String stockCode;
@override@JsonKey() final  IdeaDirection direction;
@override final  int horizonDays;
@override final  int? targetPrice;
@override final  int? stopPrice;

/// Create a copy of IdeaDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IdeaDraftCopyWith<_IdeaDraft> get copyWith => __$IdeaDraftCopyWithImpl<_IdeaDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IdeaDraft&&(identical(other.stockCode, stockCode) || other.stockCode == stockCode)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.horizonDays, horizonDays) || other.horizonDays == horizonDays)&&(identical(other.targetPrice, targetPrice) || other.targetPrice == targetPrice)&&(identical(other.stopPrice, stopPrice) || other.stopPrice == stopPrice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stockCode,direction,horizonDays,targetPrice,stopPrice);
}

@override
String toString() {
    return 'IdeaDraft(stockCode: $stockCode, direction: $direction, horizonDays: $horizonDays, targetPrice: $targetPrice, stopPrice: $stopPrice)';
}


}

/// @nodoc
abstract mixin class _$IdeaDraftCopyWith<$Res> implements $IdeaDraftCopyWith<$Res> {
  factory _$IdeaDraftCopyWith(_IdeaDraft value, $Res Function(_IdeaDraft) _then) = __$IdeaDraftCopyWithImpl;
@override @useResult
$Res call({
 String stockCode, IdeaDirection direction, int horizonDays, int? targetPrice, int? stopPrice
});




}
/// @nodoc
class __$IdeaDraftCopyWithImpl<$Res>
    implements _$IdeaDraftCopyWith<$Res> {
  __$IdeaDraftCopyWithImpl(this._self, this._then);

  final _IdeaDraft _self;
  final $Res Function(_IdeaDraft) _then;

/// Create a copy of IdeaDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stockCode = null,Object? direction = null,Object? horizonDays = null,Object? targetPrice = freezed,Object? stopPrice = freezed,}) {
  return _then(_IdeaDraft(
stockCode: null == stockCode ? _self.stockCode : stockCode // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as IdeaDirection,horizonDays: null == horizonDays ? _self.horizonDays : horizonDays // ignore: cast_nullable_to_non_nullable
as int,targetPrice: freezed == targetPrice ? _self.targetPrice : targetPrice // ignore: cast_nullable_to_non_nullable
as int?,stopPrice: freezed == stopPrice ? _self.stopPrice : stopPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$IdeaConfig {

 bool get enabled; List<int> get horizons; int get maxOpen; String? get entryCutoff; int get openCount; bool get canCreate;
/// Create a copy of IdeaConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IdeaConfigCopyWith<IdeaConfig> get copyWith => _$IdeaConfigCopyWithImpl<IdeaConfig>(this as IdeaConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as IdeaConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IdeaConfig&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&const DeepCollectionEquality().equals(other.horizons, _this.horizons)&&(identical(other.maxOpen, _this.maxOpen) || other.maxOpen == _this.maxOpen)&&(identical(other.entryCutoff, _this.entryCutoff) || other.entryCutoff == _this.entryCutoff)&&(identical(other.openCount, _this.openCount) || other.openCount == _this.openCount)&&(identical(other.canCreate, _this.canCreate) || other.canCreate == _this.canCreate));
}


@override
int get hashCode {
  final _this = this as IdeaConfig;
  return Object.hash(runtimeType,_this.enabled,const DeepCollectionEquality().hash(_this.horizons),_this.maxOpen,_this.entryCutoff,_this.openCount,_this.canCreate);
}

@override
String toString() {
  final _this = this as IdeaConfig;
  return 'IdeaConfig(enabled: ${_this.enabled}, horizons: ${_this.horizons}, maxOpen: ${_this.maxOpen}, entryCutoff: ${_this.entryCutoff}, openCount: ${_this.openCount}, canCreate: ${_this.canCreate})';
}


}

/// @nodoc
abstract mixin class $IdeaConfigCopyWith<$Res>  {
  factory $IdeaConfigCopyWith(IdeaConfig value, $Res Function(IdeaConfig) _then) = _$IdeaConfigCopyWithImpl;
@useResult
$Res call({
 bool enabled, List<int> horizons, int maxOpen, String? entryCutoff, int openCount, bool canCreate
});




}
/// @nodoc
class _$IdeaConfigCopyWithImpl<$Res>
    implements $IdeaConfigCopyWith<$Res> {
  _$IdeaConfigCopyWithImpl(this._self, this._then);

  final IdeaConfig _self;
  final $Res Function(IdeaConfig) _then;

/// Create a copy of IdeaConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? horizons = null,Object? maxOpen = null,Object? entryCutoff = freezed,Object? openCount = null,Object? canCreate = null,}) {
  return _then(IdeaConfig(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,horizons: null == horizons ? _self.horizons : horizons // ignore: cast_nullable_to_non_nullable
as List<int>,maxOpen: null == maxOpen ? _self.maxOpen : maxOpen // ignore: cast_nullable_to_non_nullable
as int,entryCutoff: freezed == entryCutoff ? _self.entryCutoff : entryCutoff // ignore: cast_nullable_to_non_nullable
as String?,openCount: null == openCount ? _self.openCount : openCount // ignore: cast_nullable_to_non_nullable
as int,canCreate: null == canCreate ? _self.canCreate : canCreate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [IdeaConfig].
extension IdeaConfigPatterns on IdeaConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IdeaConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IdeaConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IdeaConfig value)  $default,){
final _that = this;
switch (_that) {
case _IdeaConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IdeaConfig value)?  $default,){
final _that = this;
switch (_that) {
case _IdeaConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  List<int> horizons,  int maxOpen,  String? entryCutoff,  int openCount,  bool canCreate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IdeaConfig() when $default != null:
return $default(_that.enabled,_that.horizons,_that.maxOpen,_that.entryCutoff,_that.openCount,_that.canCreate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  List<int> horizons,  int maxOpen,  String? entryCutoff,  int openCount,  bool canCreate)  $default,) {final _that = this;
switch (_that) {
case _IdeaConfig():
return $default(_that.enabled,_that.horizons,_that.maxOpen,_that.entryCutoff,_that.openCount,_that.canCreate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  List<int> horizons,  int maxOpen,  String? entryCutoff,  int openCount,  bool canCreate)?  $default,) {final _that = this;
switch (_that) {
case _IdeaConfig() when $default != null:
return $default(_that.enabled,_that.horizons,_that.maxOpen,_that.entryCutoff,_that.openCount,_that.canCreate);case _:
  return null;

}
}

}

/// @nodoc


class _IdeaConfig implements IdeaConfig {
  const _IdeaConfig({this.enabled = false,  List<int> horizons = const <int>[], this.maxOpen = 0, this.entryCutoff, this.openCount = 0, this.canCreate = false}): _horizons = horizons;
  

@override@JsonKey() final  bool enabled;
 final  List<int> _horizons;
@override@JsonKey() List<int> get horizons {
  if (_horizons is EqualUnmodifiableListView) return _horizons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_horizons);
}

@override@JsonKey() final  int maxOpen;
@override final  String? entryCutoff;
@override@JsonKey() final  int openCount;
@override@JsonKey() final  bool canCreate;

/// Create a copy of IdeaConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IdeaConfigCopyWith<_IdeaConfig> get copyWith => __$IdeaConfigCopyWithImpl<_IdeaConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IdeaConfig&&(identical(other.enabled, enabled) || other.enabled == enabled)&&const DeepCollectionEquality().equals(other.horizons, _horizons)&&(identical(other.maxOpen, maxOpen) || other.maxOpen == maxOpen)&&(identical(other.entryCutoff, entryCutoff) || other.entryCutoff == entryCutoff)&&(identical(other.openCount, openCount) || other.openCount == openCount)&&(identical(other.canCreate, canCreate) || other.canCreate == canCreate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled,const DeepCollectionEquality().hash(_horizons),maxOpen,entryCutoff,openCount,canCreate);
}

@override
String toString() {
    return 'IdeaConfig(enabled: $enabled, horizons: $horizons, maxOpen: $maxOpen, entryCutoff: $entryCutoff, openCount: $openCount, canCreate: $canCreate)';
}


}

/// @nodoc
abstract mixin class _$IdeaConfigCopyWith<$Res> implements $IdeaConfigCopyWith<$Res> {
  factory _$IdeaConfigCopyWith(_IdeaConfig value, $Res Function(_IdeaConfig) _then) = __$IdeaConfigCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, List<int> horizons, int maxOpen, String? entryCutoff, int openCount, bool canCreate
});




}
/// @nodoc
class __$IdeaConfigCopyWithImpl<$Res>
    implements _$IdeaConfigCopyWith<$Res> {
  __$IdeaConfigCopyWithImpl(this._self, this._then);

  final _IdeaConfig _self;
  final $Res Function(_IdeaConfig) _then;

/// Create a copy of IdeaConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? horizons = null,Object? maxOpen = null,Object? entryCutoff = freezed,Object? openCount = null,Object? canCreate = null,}) {
  return _then(_IdeaConfig(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,horizons: null == horizons ? _self._horizons : horizons // ignore: cast_nullable_to_non_nullable
as List<int>,maxOpen: null == maxOpen ? _self.maxOpen : maxOpen // ignore: cast_nullable_to_non_nullable
as int,entryCutoff: freezed == entryCutoff ? _self.entryCutoff : entryCutoff // ignore: cast_nullable_to_non_nullable
as String?,openCount: null == openCount ? _self.openCount : openCount // ignore: cast_nullable_to_non_nullable
as int,canCreate: null == canCreate ? _self.canCreate : canCreate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
