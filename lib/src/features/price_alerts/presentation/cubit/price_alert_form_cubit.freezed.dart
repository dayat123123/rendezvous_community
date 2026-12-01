// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'price_alert_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PriceAlertFormState {

 PriceAlertDraft get draft; LoadStatus get status; bool get editingActive; PriceAlertConfig? get config; PriceAlertQuote? get quote; bool get saving; PriceAlert? get saved; Object? get loadError; Object? get error; int get errorId;
/// Create a copy of PriceAlertFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceAlertFormStateCopyWith<PriceAlertFormState> get copyWith => _$PriceAlertFormStateCopyWithImpl<PriceAlertFormState>(this as PriceAlertFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PriceAlertFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceAlertFormState&&(identical(other.draft, _this.draft) || other.draft == _this.draft)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.editingActive, _this.editingActive) || other.editingActive == _this.editingActive)&&(identical(other.config, _this.config) || other.config == _this.config)&&(identical(other.quote, _this.quote) || other.quote == _this.quote)&&(identical(other.saving, _this.saving) || other.saving == _this.saving)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&const DeepCollectionEquality().equals(other.loadError, _this.loadError)&&const DeepCollectionEquality().equals(other.error, _this.error)&&(identical(other.errorId, _this.errorId) || other.errorId == _this.errorId));
}


@override
int get hashCode {
  final _this = this as PriceAlertFormState;
  return Object.hash(runtimeType,_this.draft,_this.status,_this.editingActive,_this.config,_this.quote,_this.saving,_this.saved,const DeepCollectionEquality().hash(_this.loadError),const DeepCollectionEquality().hash(_this.error),_this.errorId);
}

@override
String toString() {
  final _this = this as PriceAlertFormState;
  return 'PriceAlertFormState(draft: ${_this.draft}, status: ${_this.status}, editingActive: ${_this.editingActive}, config: ${_this.config}, quote: ${_this.quote}, saving: ${_this.saving}, saved: ${_this.saved}, loadError: ${_this.loadError}, error: ${_this.error}, errorId: ${_this.errorId})';
}


}

/// @nodoc
abstract mixin class $PriceAlertFormStateCopyWith<$Res>  {
  factory $PriceAlertFormStateCopyWith(PriceAlertFormState value, $Res Function(PriceAlertFormState) _then) = _$PriceAlertFormStateCopyWithImpl;
@useResult
$Res call({
 PriceAlertDraft draft, LoadStatus status, bool editingActive, PriceAlertConfig? config, PriceAlertQuote? quote, bool saving, PriceAlert? saved, Object? loadError, Object? error, int errorId
});


$PriceAlertDraftCopyWith<$Res> get draft;$PriceAlertConfigCopyWith<$Res>? get config;$PriceAlertQuoteCopyWith<$Res>? get quote;$PriceAlertCopyWith<$Res>? get saved;

}
/// @nodoc
class _$PriceAlertFormStateCopyWithImpl<$Res>
    implements $PriceAlertFormStateCopyWith<$Res> {
  _$PriceAlertFormStateCopyWithImpl(this._self, this._then);

  final PriceAlertFormState _self;
  final $Res Function(PriceAlertFormState) _then;

/// Create a copy of PriceAlertFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = null,Object? status = null,Object? editingActive = null,Object? config = freezed,Object? quote = freezed,Object? saving = null,Object? saved = freezed,Object? loadError = freezed,Object? error = freezed,Object? errorId = null,}) {
  return _then(PriceAlertFormState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as PriceAlertDraft,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,editingActive: null == editingActive ? _self.editingActive : editingActive // ignore: cast_nullable_to_non_nullable
as bool,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as PriceAlertConfig?,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as PriceAlertQuote?,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as PriceAlert?,loadError: freezed == loadError ? _self.loadError : loadError ,error: freezed == error ? _self.error : error ,errorId: null == errorId ? _self.errorId : errorId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of PriceAlertFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceAlertDraftCopyWith<$Res> get draft {
  
  return $PriceAlertDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}/// Create a copy of PriceAlertFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceAlertConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $PriceAlertConfigCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}/// Create a copy of PriceAlertFormState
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
}/// Create a copy of PriceAlertFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceAlertCopyWith<$Res>? get saved {
    if (_self.saved == null) {
    return null;
  }

  return $PriceAlertCopyWith<$Res>(_self.saved!, (value) {
    return _then(_self.copyWith(saved: value));
  });
}
}


/// Adds pattern-matching-related methods to [PriceAlertFormState].
extension PriceAlertFormStatePatterns on PriceAlertFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceAlertFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceAlertFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceAlertFormState value)  $default,){
final _that = this;
switch (_that) {
case _PriceAlertFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceAlertFormState value)?  $default,){
final _that = this;
switch (_that) {
case _PriceAlertFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PriceAlertDraft draft,  LoadStatus status,  bool editingActive,  PriceAlertConfig? config,  PriceAlertQuote? quote,  bool saving,  PriceAlert? saved,  Object? loadError,  Object? error,  int errorId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceAlertFormState() when $default != null:
return $default(_that.draft,_that.status,_that.editingActive,_that.config,_that.quote,_that.saving,_that.saved,_that.loadError,_that.error,_that.errorId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PriceAlertDraft draft,  LoadStatus status,  bool editingActive,  PriceAlertConfig? config,  PriceAlertQuote? quote,  bool saving,  PriceAlert? saved,  Object? loadError,  Object? error,  int errorId)  $default,) {final _that = this;
switch (_that) {
case _PriceAlertFormState():
return $default(_that.draft,_that.status,_that.editingActive,_that.config,_that.quote,_that.saving,_that.saved,_that.loadError,_that.error,_that.errorId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PriceAlertDraft draft,  LoadStatus status,  bool editingActive,  PriceAlertConfig? config,  PriceAlertQuote? quote,  bool saving,  PriceAlert? saved,  Object? loadError,  Object? error,  int errorId)?  $default,) {final _that = this;
switch (_that) {
case _PriceAlertFormState() when $default != null:
return $default(_that.draft,_that.status,_that.editingActive,_that.config,_that.quote,_that.saving,_that.saved,_that.loadError,_that.error,_that.errorId);case _:
  return null;

}
}

}

/// @nodoc


class _PriceAlertFormState extends PriceAlertFormState {
  const _PriceAlertFormState({required this.draft, this.status = LoadStatus.initial, this.editingActive = false, this.config, this.quote, this.saving = false, this.saved, this.loadError, this.error, this.errorId = 0}): super._();
  

@override final  PriceAlertDraft draft;
@override@JsonKey() final  LoadStatus status;
@override@JsonKey() final  bool editingActive;
@override final  PriceAlertConfig? config;
@override final  PriceAlertQuote? quote;
@override@JsonKey() final  bool saving;
@override final  PriceAlert? saved;
@override final  Object? loadError;
@override final  Object? error;
@override@JsonKey() final  int errorId;

/// Create a copy of PriceAlertFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceAlertFormStateCopyWith<_PriceAlertFormState> get copyWith => __$PriceAlertFormStateCopyWithImpl<_PriceAlertFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceAlertFormState&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.status, status) || other.status == status)&&(identical(other.editingActive, editingActive) || other.editingActive == editingActive)&&(identical(other.config, config) || other.config == config)&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.saved, saved) || other.saved == saved)&&const DeepCollectionEquality().equals(other.loadError, loadError)&&const DeepCollectionEquality().equals(other.error, error)&&(identical(other.errorId, errorId) || other.errorId == errorId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,draft,status,editingActive,config,quote,saving,saved,const DeepCollectionEquality().hash(loadError),const DeepCollectionEquality().hash(error),errorId);
}

@override
String toString() {
    return 'PriceAlertFormState(draft: $draft, status: $status, editingActive: $editingActive, config: $config, quote: $quote, saving: $saving, saved: $saved, loadError: $loadError, error: $error, errorId: $errorId)';
}


}

/// @nodoc
abstract mixin class _$PriceAlertFormStateCopyWith<$Res> implements $PriceAlertFormStateCopyWith<$Res> {
  factory _$PriceAlertFormStateCopyWith(_PriceAlertFormState value, $Res Function(_PriceAlertFormState) _then) = __$PriceAlertFormStateCopyWithImpl;
@override @useResult
$Res call({
 PriceAlertDraft draft, LoadStatus status, bool editingActive, PriceAlertConfig? config, PriceAlertQuote? quote, bool saving, PriceAlert? saved, Object? loadError, Object? error, int errorId
});


@override $PriceAlertDraftCopyWith<$Res> get draft;@override $PriceAlertConfigCopyWith<$Res>? get config;@override $PriceAlertQuoteCopyWith<$Res>? get quote;@override $PriceAlertCopyWith<$Res>? get saved;

}
/// @nodoc
class __$PriceAlertFormStateCopyWithImpl<$Res>
    implements _$PriceAlertFormStateCopyWith<$Res> {
  __$PriceAlertFormStateCopyWithImpl(this._self, this._then);

  final _PriceAlertFormState _self;
  final $Res Function(_PriceAlertFormState) _then;

/// Create a copy of PriceAlertFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? status = null,Object? editingActive = null,Object? config = freezed,Object? quote = freezed,Object? saving = null,Object? saved = freezed,Object? loadError = freezed,Object? error = freezed,Object? errorId = null,}) {
  return _then(_PriceAlertFormState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as PriceAlertDraft,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,editingActive: null == editingActive ? _self.editingActive : editingActive // ignore: cast_nullable_to_non_nullable
as bool,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as PriceAlertConfig?,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as PriceAlertQuote?,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as PriceAlert?,loadError: freezed == loadError ? _self.loadError : loadError ,error: freezed == error ? _self.error : error ,errorId: null == errorId ? _self.errorId : errorId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of PriceAlertFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceAlertDraftCopyWith<$Res> get draft {
  
  return $PriceAlertDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}/// Create a copy of PriceAlertFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceAlertConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $PriceAlertConfigCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}/// Create a copy of PriceAlertFormState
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
}/// Create a copy of PriceAlertFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceAlertCopyWith<$Res>? get saved {
    if (_self.saved == null) {
    return null;
  }

  return $PriceAlertCopyWith<$Res>(_self.saved!, (value) {
    return _then(_self.copyWith(saved: value));
  });
}
}

// dart format on
