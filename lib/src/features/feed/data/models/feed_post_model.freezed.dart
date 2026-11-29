// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_post_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedPostModel {

 String get id; String get authorId; String get authorUsername; String? get authorDisplayName; String? get authorAvatarUrl; bool get authorIsVerified; String get body; String? get sentiment;@JsonKey(fromJson: attachmentsFromJson) List<AttachmentModel> get attachments; int get likeCount; int get commentCount; List<String> get stockCodes; bool get likedByMe; PollModel? get poll; DateTime? get editedAt; DateTime get createdAt; String get cursor; bool? get isBookmarked; List<String>? get hashtags; bool? get isBot; bool? get authorIsOfficial; String? get moderationStatus; Map<String, dynamic>? get topComment; bool? get canComment; String? get commentAudience; String? get commentRestriction; bool? get commentsOffByAccount; String? get myReaction; Object? get reactionSummary;@JsonKey(readValue: readPostAttachments, fromJson: infoCardFromAttachments, includeToJson: false) PostInfoCard? get card;@JsonKey(readValue: readPostAttachments, fromJson: postFilesFromAttachments, includeToJson: false) List<Attachment> get files; Map<String, dynamic>? get quotedPost; int? get quoteCount; bool? get canQuote; Map<String, dynamic>? get idea;
/// Create a copy of FeedPostModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedPostModelCopyWith<FeedPostModel> get copyWith => _$FeedPostModelCopyWithImpl<FeedPostModel>(this as FeedPostModel, _$identity);

  /// Serializes this FeedPostModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeedPostModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedPostModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.authorId, _this.authorId) || other.authorId == _this.authorId)&&(identical(other.authorUsername, _this.authorUsername) || other.authorUsername == _this.authorUsername)&&(identical(other.authorDisplayName, _this.authorDisplayName) || other.authorDisplayName == _this.authorDisplayName)&&(identical(other.authorAvatarUrl, _this.authorAvatarUrl) || other.authorAvatarUrl == _this.authorAvatarUrl)&&(identical(other.authorIsVerified, _this.authorIsVerified) || other.authorIsVerified == _this.authorIsVerified)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.sentiment, _this.sentiment) || other.sentiment == _this.sentiment)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments)&&(identical(other.likeCount, _this.likeCount) || other.likeCount == _this.likeCount)&&(identical(other.commentCount, _this.commentCount) || other.commentCount == _this.commentCount)&&const DeepCollectionEquality().equals(other.stockCodes, _this.stockCodes)&&(identical(other.likedByMe, _this.likedByMe) || other.likedByMe == _this.likedByMe)&&(identical(other.poll, _this.poll) || other.poll == _this.poll)&&(identical(other.editedAt, _this.editedAt) || other.editedAt == _this.editedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.cursor, _this.cursor) || other.cursor == _this.cursor)&&(identical(other.isBookmarked, _this.isBookmarked) || other.isBookmarked == _this.isBookmarked)&&const DeepCollectionEquality().equals(other.hashtags, _this.hashtags)&&(identical(other.isBot, _this.isBot) || other.isBot == _this.isBot)&&(identical(other.authorIsOfficial, _this.authorIsOfficial) || other.authorIsOfficial == _this.authorIsOfficial)&&(identical(other.moderationStatus, _this.moderationStatus) || other.moderationStatus == _this.moderationStatus)&&const DeepCollectionEquality().equals(other.topComment, _this.topComment)&&(identical(other.canComment, _this.canComment) || other.canComment == _this.canComment)&&(identical(other.commentAudience, _this.commentAudience) || other.commentAudience == _this.commentAudience)&&(identical(other.commentRestriction, _this.commentRestriction) || other.commentRestriction == _this.commentRestriction)&&(identical(other.commentsOffByAccount, _this.commentsOffByAccount) || other.commentsOffByAccount == _this.commentsOffByAccount)&&(identical(other.myReaction, _this.myReaction) || other.myReaction == _this.myReaction)&&const DeepCollectionEquality().equals(other.reactionSummary, _this.reactionSummary)&&(identical(other.card, _this.card) || other.card == _this.card)&&const DeepCollectionEquality().equals(other.files, _this.files)&&const DeepCollectionEquality().equals(other.quotedPost, _this.quotedPost)&&(identical(other.quoteCount, _this.quoteCount) || other.quoteCount == _this.quoteCount)&&(identical(other.canQuote, _this.canQuote) || other.canQuote == _this.canQuote)&&const DeepCollectionEquality().equals(other.idea, _this.idea));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeedPostModel;
  return Object.hashAll([runtimeType,_this.id,_this.authorId,_this.authorUsername,_this.authorDisplayName,_this.authorAvatarUrl,_this.authorIsVerified,_this.body,_this.sentiment,const DeepCollectionEquality().hash(_this.attachments),_this.likeCount,_this.commentCount,const DeepCollectionEquality().hash(_this.stockCodes),_this.likedByMe,_this.poll,_this.editedAt,_this.createdAt,_this.cursor,_this.isBookmarked,const DeepCollectionEquality().hash(_this.hashtags),_this.isBot,_this.authorIsOfficial,_this.moderationStatus,const DeepCollectionEquality().hash(_this.topComment),_this.canComment,_this.commentAudience,_this.commentRestriction,_this.commentsOffByAccount,_this.myReaction,const DeepCollectionEquality().hash(_this.reactionSummary),_this.card,const DeepCollectionEquality().hash(_this.files),const DeepCollectionEquality().hash(_this.quotedPost),_this.quoteCount,_this.canQuote,const DeepCollectionEquality().hash(_this.idea)]);
}

@override
String toString() {
  final _this = this as FeedPostModel;
  return 'FeedPostModel(id: ${_this.id}, authorId: ${_this.authorId}, authorUsername: ${_this.authorUsername}, authorDisplayName: ${_this.authorDisplayName}, authorAvatarUrl: ${_this.authorAvatarUrl}, authorIsVerified: ${_this.authorIsVerified}, body: ${_this.body}, sentiment: ${_this.sentiment}, attachments: ${_this.attachments}, likeCount: ${_this.likeCount}, commentCount: ${_this.commentCount}, stockCodes: ${_this.stockCodes}, likedByMe: ${_this.likedByMe}, poll: ${_this.poll}, editedAt: ${_this.editedAt}, createdAt: ${_this.createdAt}, cursor: ${_this.cursor}, isBookmarked: ${_this.isBookmarked}, hashtags: ${_this.hashtags}, isBot: ${_this.isBot}, authorIsOfficial: ${_this.authorIsOfficial}, moderationStatus: ${_this.moderationStatus}, topComment: ${_this.topComment}, canComment: ${_this.canComment}, commentAudience: ${_this.commentAudience}, commentRestriction: ${_this.commentRestriction}, commentsOffByAccount: ${_this.commentsOffByAccount}, myReaction: ${_this.myReaction}, reactionSummary: ${_this.reactionSummary}, card: ${_this.card}, files: ${_this.files}, quotedPost: ${_this.quotedPost}, quoteCount: ${_this.quoteCount}, canQuote: ${_this.canQuote}, idea: ${_this.idea})';
}


}

/// @nodoc
abstract mixin class $FeedPostModelCopyWith<$Res>  {
  factory $FeedPostModelCopyWith(FeedPostModel value, $Res Function(FeedPostModel) _then) = _$FeedPostModelCopyWithImpl;
@useResult
$Res call({
 String id, String authorId, String authorUsername, String? authorDisplayName, String? authorAvatarUrl, bool authorIsVerified, String body, String? sentiment,@JsonKey(fromJson: attachmentsFromJson) List<AttachmentModel> attachments, int likeCount, int commentCount, List<String> stockCodes, bool likedByMe, PollModel? poll, DateTime? editedAt, DateTime createdAt, String cursor, bool? isBookmarked, List<String>? hashtags, bool? isBot, bool? authorIsOfficial, String? moderationStatus, Map<String, dynamic>? topComment, bool? canComment, String? commentAudience, String? commentRestriction, bool? commentsOffByAccount, String? myReaction, Object? reactionSummary,@JsonKey(readValue: readPostAttachments, fromJson: infoCardFromAttachments, includeToJson: false) PostInfoCard? card,@JsonKey(readValue: readPostAttachments, fromJson: postFilesFromAttachments, includeToJson: false) List<Attachment> files, Map<String, dynamic>? quotedPost, int? quoteCount, bool? canQuote, Map<String, dynamic>? idea
});


$PollModelCopyWith<$Res>? get poll;

}
/// @nodoc
class _$FeedPostModelCopyWithImpl<$Res>
    implements $FeedPostModelCopyWith<$Res> {
  _$FeedPostModelCopyWithImpl(this._self, this._then);

  final FeedPostModel _self;
  final $Res Function(FeedPostModel) _then;

/// Create a copy of FeedPostModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? authorId = null,Object? authorUsername = null,Object? authorDisplayName = freezed,Object? authorAvatarUrl = freezed,Object? authorIsVerified = null,Object? body = null,Object? sentiment = freezed,Object? attachments = null,Object? likeCount = null,Object? commentCount = null,Object? stockCodes = null,Object? likedByMe = null,Object? poll = freezed,Object? editedAt = freezed,Object? createdAt = null,Object? cursor = null,Object? isBookmarked = freezed,Object? hashtags = freezed,Object? isBot = freezed,Object? authorIsOfficial = freezed,Object? moderationStatus = freezed,Object? topComment = freezed,Object? canComment = freezed,Object? commentAudience = freezed,Object? commentRestriction = freezed,Object? commentsOffByAccount = freezed,Object? myReaction = freezed,Object? reactionSummary = freezed,Object? card = freezed,Object? files = null,Object? quotedPost = freezed,Object? quoteCount = freezed,Object? canQuote = freezed,Object? idea = freezed,}) {
  return _then(FeedPostModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,authorUsername: null == authorUsername ? _self.authorUsername : authorUsername // ignore: cast_nullable_to_non_nullable
as String,authorDisplayName: freezed == authorDisplayName ? _self.authorDisplayName : authorDisplayName // ignore: cast_nullable_to_non_nullable
as String?,authorAvatarUrl: freezed == authorAvatarUrl ? _self.authorAvatarUrl : authorAvatarUrl // ignore: cast_nullable_to_non_nullable
as String?,authorIsVerified: null == authorIsVerified ? _self.authorIsVerified : authorIsVerified // ignore: cast_nullable_to_non_nullable
as bool,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,sentiment: freezed == sentiment ? _self.sentiment : sentiment // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<AttachmentModel>,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,stockCodes: null == stockCodes ? _self.stockCodes : stockCodes // ignore: cast_nullable_to_non_nullable
as List<String>,likedByMe: null == likedByMe ? _self.likedByMe : likedByMe // ignore: cast_nullable_to_non_nullable
as bool,poll: freezed == poll ? _self.poll : poll // ignore: cast_nullable_to_non_nullable
as PollModel?,editedAt: freezed == editedAt ? _self.editedAt : editedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,cursor: null == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as String,isBookmarked: freezed == isBookmarked ? _self.isBookmarked : isBookmarked // ignore: cast_nullable_to_non_nullable
as bool?,hashtags: freezed == hashtags ? _self.hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<String>?,isBot: freezed == isBot ? _self.isBot : isBot // ignore: cast_nullable_to_non_nullable
as bool?,authorIsOfficial: freezed == authorIsOfficial ? _self.authorIsOfficial : authorIsOfficial // ignore: cast_nullable_to_non_nullable
as bool?,moderationStatus: freezed == moderationStatus ? _self.moderationStatus : moderationStatus // ignore: cast_nullable_to_non_nullable
as String?,topComment: freezed == topComment ? _self.topComment : topComment // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,canComment: freezed == canComment ? _self.canComment : canComment // ignore: cast_nullable_to_non_nullable
as bool?,commentAudience: freezed == commentAudience ? _self.commentAudience : commentAudience // ignore: cast_nullable_to_non_nullable
as String?,commentRestriction: freezed == commentRestriction ? _self.commentRestriction : commentRestriction // ignore: cast_nullable_to_non_nullable
as String?,commentsOffByAccount: freezed == commentsOffByAccount ? _self.commentsOffByAccount : commentsOffByAccount // ignore: cast_nullable_to_non_nullable
as bool?,myReaction: freezed == myReaction ? _self.myReaction : myReaction // ignore: cast_nullable_to_non_nullable
as String?,reactionSummary: freezed == reactionSummary ? _self.reactionSummary : reactionSummary ,card: freezed == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as PostInfoCard?,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<Attachment>,quotedPost: freezed == quotedPost ? _self.quotedPost : quotedPost // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,quoteCount: freezed == quoteCount ? _self.quoteCount : quoteCount // ignore: cast_nullable_to_non_nullable
as int?,canQuote: freezed == canQuote ? _self.canQuote : canQuote // ignore: cast_nullable_to_non_nullable
as bool?,idea: freezed == idea ? _self.idea : idea // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}
/// Create a copy of FeedPostModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PollModelCopyWith<$Res>? get poll {
    if (_self.poll == null) {
    return null;
  }

  return $PollModelCopyWith<$Res>(_self.poll!, (value) {
    return _then(_self.copyWith(poll: value));
  });
}
}


/// Adds pattern-matching-related methods to [FeedPostModel].
extension FeedPostModelPatterns on FeedPostModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedPostModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedPostModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedPostModel value)  $default,){
final _that = this;
switch (_that) {
case _FeedPostModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedPostModel value)?  $default,){
final _that = this;
switch (_that) {
case _FeedPostModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String authorId,  String authorUsername,  String? authorDisplayName,  String? authorAvatarUrl,  bool authorIsVerified,  String body,  String? sentiment, @JsonKey(fromJson: attachmentsFromJson)  List<AttachmentModel> attachments,  int likeCount,  int commentCount,  List<String> stockCodes,  bool likedByMe,  PollModel? poll,  DateTime? editedAt,  DateTime createdAt,  String cursor,  bool? isBookmarked,  List<String>? hashtags,  bool? isBot,  bool? authorIsOfficial,  String? moderationStatus,  Map<String, dynamic>? topComment,  bool? canComment,  String? commentAudience,  String? commentRestriction,  bool? commentsOffByAccount,  String? myReaction,  Object? reactionSummary, @JsonKey(readValue: readPostAttachments, fromJson: infoCardFromAttachments, includeToJson: false)  PostInfoCard? card, @JsonKey(readValue: readPostAttachments, fromJson: postFilesFromAttachments, includeToJson: false)  List<Attachment> files,  Map<String, dynamic>? quotedPost,  int? quoteCount,  bool? canQuote,  Map<String, dynamic>? idea)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedPostModel() when $default != null:
return $default(_that.id,_that.authorId,_that.authorUsername,_that.authorDisplayName,_that.authorAvatarUrl,_that.authorIsVerified,_that.body,_that.sentiment,_that.attachments,_that.likeCount,_that.commentCount,_that.stockCodes,_that.likedByMe,_that.poll,_that.editedAt,_that.createdAt,_that.cursor,_that.isBookmarked,_that.hashtags,_that.isBot,_that.authorIsOfficial,_that.moderationStatus,_that.topComment,_that.canComment,_that.commentAudience,_that.commentRestriction,_that.commentsOffByAccount,_that.myReaction,_that.reactionSummary,_that.card,_that.files,_that.quotedPost,_that.quoteCount,_that.canQuote,_that.idea);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String authorId,  String authorUsername,  String? authorDisplayName,  String? authorAvatarUrl,  bool authorIsVerified,  String body,  String? sentiment, @JsonKey(fromJson: attachmentsFromJson)  List<AttachmentModel> attachments,  int likeCount,  int commentCount,  List<String> stockCodes,  bool likedByMe,  PollModel? poll,  DateTime? editedAt,  DateTime createdAt,  String cursor,  bool? isBookmarked,  List<String>? hashtags,  bool? isBot,  bool? authorIsOfficial,  String? moderationStatus,  Map<String, dynamic>? topComment,  bool? canComment,  String? commentAudience,  String? commentRestriction,  bool? commentsOffByAccount,  String? myReaction,  Object? reactionSummary, @JsonKey(readValue: readPostAttachments, fromJson: infoCardFromAttachments, includeToJson: false)  PostInfoCard? card, @JsonKey(readValue: readPostAttachments, fromJson: postFilesFromAttachments, includeToJson: false)  List<Attachment> files,  Map<String, dynamic>? quotedPost,  int? quoteCount,  bool? canQuote,  Map<String, dynamic>? idea)  $default,) {final _that = this;
switch (_that) {
case _FeedPostModel():
return $default(_that.id,_that.authorId,_that.authorUsername,_that.authorDisplayName,_that.authorAvatarUrl,_that.authorIsVerified,_that.body,_that.sentiment,_that.attachments,_that.likeCount,_that.commentCount,_that.stockCodes,_that.likedByMe,_that.poll,_that.editedAt,_that.createdAt,_that.cursor,_that.isBookmarked,_that.hashtags,_that.isBot,_that.authorIsOfficial,_that.moderationStatus,_that.topComment,_that.canComment,_that.commentAudience,_that.commentRestriction,_that.commentsOffByAccount,_that.myReaction,_that.reactionSummary,_that.card,_that.files,_that.quotedPost,_that.quoteCount,_that.canQuote,_that.idea);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String authorId,  String authorUsername,  String? authorDisplayName,  String? authorAvatarUrl,  bool authorIsVerified,  String body,  String? sentiment, @JsonKey(fromJson: attachmentsFromJson)  List<AttachmentModel> attachments,  int likeCount,  int commentCount,  List<String> stockCodes,  bool likedByMe,  PollModel? poll,  DateTime? editedAt,  DateTime createdAt,  String cursor,  bool? isBookmarked,  List<String>? hashtags,  bool? isBot,  bool? authorIsOfficial,  String? moderationStatus,  Map<String, dynamic>? topComment,  bool? canComment,  String? commentAudience,  String? commentRestriction,  bool? commentsOffByAccount,  String? myReaction,  Object? reactionSummary, @JsonKey(readValue: readPostAttachments, fromJson: infoCardFromAttachments, includeToJson: false)  PostInfoCard? card, @JsonKey(readValue: readPostAttachments, fromJson: postFilesFromAttachments, includeToJson: false)  List<Attachment> files,  Map<String, dynamic>? quotedPost,  int? quoteCount,  bool? canQuote,  Map<String, dynamic>? idea)?  $default,) {final _that = this;
switch (_that) {
case _FeedPostModel() when $default != null:
return $default(_that.id,_that.authorId,_that.authorUsername,_that.authorDisplayName,_that.authorAvatarUrl,_that.authorIsVerified,_that.body,_that.sentiment,_that.attachments,_that.likeCount,_that.commentCount,_that.stockCodes,_that.likedByMe,_that.poll,_that.editedAt,_that.createdAt,_that.cursor,_that.isBookmarked,_that.hashtags,_that.isBot,_that.authorIsOfficial,_that.moderationStatus,_that.topComment,_that.canComment,_that.commentAudience,_that.commentRestriction,_that.commentsOffByAccount,_that.myReaction,_that.reactionSummary,_that.card,_that.files,_that.quotedPost,_that.quoteCount,_that.canQuote,_that.idea);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeedPostModel extends FeedPostModel {
  const _FeedPostModel({required this.id, required this.authorId, required this.authorUsername, this.authorDisplayName, this.authorAvatarUrl, this.authorIsVerified = false, required this.body, this.sentiment, @JsonKey(fromJson: attachmentsFromJson)  List<AttachmentModel> attachments = const <AttachmentModel>[], this.likeCount = 0, this.commentCount = 0,  List<String> stockCodes = const <String>[], this.likedByMe = false, this.poll, this.editedAt, required this.createdAt, this.cursor = '', this.isBookmarked,  List<String>? hashtags, this.isBot, this.authorIsOfficial, this.moderationStatus,  Map<String, dynamic>? topComment, this.canComment, this.commentAudience, this.commentRestriction, this.commentsOffByAccount, this.myReaction, this.reactionSummary, @JsonKey(readValue: readPostAttachments, fromJson: infoCardFromAttachments, includeToJson: false) this.card, @JsonKey(readValue: readPostAttachments, fromJson: postFilesFromAttachments, includeToJson: false)  List<Attachment> files = const <Attachment>[],  Map<String, dynamic>? quotedPost, this.quoteCount, this.canQuote,  Map<String, dynamic>? idea}): _attachments = attachments,_stockCodes = stockCodes,_hashtags = hashtags,_topComment = topComment,_files = files,_quotedPost = quotedPost,_idea = idea,super._();
  factory _FeedPostModel.fromJson(Map<String, dynamic> json) => _$FeedPostModelFromJson(json);

@override final  String id;
@override final  String authorId;
@override final  String authorUsername;
@override final  String? authorDisplayName;
@override final  String? authorAvatarUrl;
@override@JsonKey() final  bool authorIsVerified;
@override final  String body;
@override final  String? sentiment;
 final  List<AttachmentModel> _attachments;
@override@JsonKey(fromJson: attachmentsFromJson) List<AttachmentModel> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}

@override@JsonKey() final  int likeCount;
@override@JsonKey() final  int commentCount;
 final  List<String> _stockCodes;
@override@JsonKey() List<String> get stockCodes {
  if (_stockCodes is EqualUnmodifiableListView) return _stockCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stockCodes);
}

@override@JsonKey() final  bool likedByMe;
@override final  PollModel? poll;
@override final  DateTime? editedAt;
@override final  DateTime createdAt;
@override@JsonKey() final  String cursor;
@override final  bool? isBookmarked;
 final  List<String>? _hashtags;
@override List<String>? get hashtags {
  final value = _hashtags;
  if (value == null) return null;
  if (_hashtags is EqualUnmodifiableListView) return _hashtags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool? isBot;
@override final  bool? authorIsOfficial;
@override final  String? moderationStatus;
 final  Map<String, dynamic>? _topComment;
@override Map<String, dynamic>? get topComment {
  final value = _topComment;
  if (value == null) return null;
  if (_topComment is EqualUnmodifiableMapView) return _topComment;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  bool? canComment;
@override final  String? commentAudience;
@override final  String? commentRestriction;
@override final  bool? commentsOffByAccount;
@override final  String? myReaction;
@override final  Object? reactionSummary;
@override@JsonKey(readValue: readPostAttachments, fromJson: infoCardFromAttachments, includeToJson: false) final  PostInfoCard? card;
 final  List<Attachment> _files;
@override@JsonKey(readValue: readPostAttachments, fromJson: postFilesFromAttachments, includeToJson: false) List<Attachment> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

 final  Map<String, dynamic>? _quotedPost;
@override Map<String, dynamic>? get quotedPost {
  final value = _quotedPost;
  if (value == null) return null;
  if (_quotedPost is EqualUnmodifiableMapView) return _quotedPost;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  int? quoteCount;
@override final  bool? canQuote;
 final  Map<String, dynamic>? _idea;
@override Map<String, dynamic>? get idea {
  final value = _idea;
  if (value == null) return null;
  if (_idea is EqualUnmodifiableMapView) return _idea;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of FeedPostModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedPostModelCopyWith<_FeedPostModel> get copyWith => __$FeedPostModelCopyWithImpl<_FeedPostModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeedPostModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedPostModel&&(identical(other.id, id) || other.id == id)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.authorUsername, authorUsername) || other.authorUsername == authorUsername)&&(identical(other.authorDisplayName, authorDisplayName) || other.authorDisplayName == authorDisplayName)&&(identical(other.authorAvatarUrl, authorAvatarUrl) || other.authorAvatarUrl == authorAvatarUrl)&&(identical(other.authorIsVerified, authorIsVerified) || other.authorIsVerified == authorIsVerified)&&(identical(other.body, body) || other.body == body)&&(identical(other.sentiment, sentiment) || other.sentiment == sentiment)&&const DeepCollectionEquality().equals(other.attachments, _attachments)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount)&&const DeepCollectionEquality().equals(other.stockCodes, _stockCodes)&&(identical(other.likedByMe, likedByMe) || other.likedByMe == likedByMe)&&(identical(other.poll, poll) || other.poll == poll)&&(identical(other.editedAt, editedAt) || other.editedAt == editedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.cursor, cursor) || other.cursor == cursor)&&(identical(other.isBookmarked, isBookmarked) || other.isBookmarked == isBookmarked)&&const DeepCollectionEquality().equals(other.hashtags, _hashtags)&&(identical(other.isBot, isBot) || other.isBot == isBot)&&(identical(other.authorIsOfficial, authorIsOfficial) || other.authorIsOfficial == authorIsOfficial)&&(identical(other.moderationStatus, moderationStatus) || other.moderationStatus == moderationStatus)&&const DeepCollectionEquality().equals(other.topComment, _topComment)&&(identical(other.canComment, canComment) || other.canComment == canComment)&&(identical(other.commentAudience, commentAudience) || other.commentAudience == commentAudience)&&(identical(other.commentRestriction, commentRestriction) || other.commentRestriction == commentRestriction)&&(identical(other.commentsOffByAccount, commentsOffByAccount) || other.commentsOffByAccount == commentsOffByAccount)&&(identical(other.myReaction, myReaction) || other.myReaction == myReaction)&&const DeepCollectionEquality().equals(other.reactionSummary, reactionSummary)&&(identical(other.card, card) || other.card == card)&&const DeepCollectionEquality().equals(other.files, _files)&&const DeepCollectionEquality().equals(other.quotedPost, _quotedPost)&&(identical(other.quoteCount, quoteCount) || other.quoteCount == quoteCount)&&(identical(other.canQuote, canQuote) || other.canQuote == canQuote)&&const DeepCollectionEquality().equals(other.idea, _idea));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,authorId,authorUsername,authorDisplayName,authorAvatarUrl,authorIsVerified,body,sentiment,const DeepCollectionEquality().hash(_attachments),likeCount,commentCount,const DeepCollectionEquality().hash(_stockCodes),likedByMe,poll,editedAt,createdAt,cursor,isBookmarked,const DeepCollectionEquality().hash(_hashtags),isBot,authorIsOfficial,moderationStatus,const DeepCollectionEquality().hash(_topComment),canComment,commentAudience,commentRestriction,commentsOffByAccount,myReaction,const DeepCollectionEquality().hash(reactionSummary),card,const DeepCollectionEquality().hash(_files),const DeepCollectionEquality().hash(_quotedPost),quoteCount,canQuote,const DeepCollectionEquality().hash(_idea)]);
}

@override
String toString() {
    return 'FeedPostModel(id: $id, authorId: $authorId, authorUsername: $authorUsername, authorDisplayName: $authorDisplayName, authorAvatarUrl: $authorAvatarUrl, authorIsVerified: $authorIsVerified, body: $body, sentiment: $sentiment, attachments: $attachments, likeCount: $likeCount, commentCount: $commentCount, stockCodes: $stockCodes, likedByMe: $likedByMe, poll: $poll, editedAt: $editedAt, createdAt: $createdAt, cursor: $cursor, isBookmarked: $isBookmarked, hashtags: $hashtags, isBot: $isBot, authorIsOfficial: $authorIsOfficial, moderationStatus: $moderationStatus, topComment: $topComment, canComment: $canComment, commentAudience: $commentAudience, commentRestriction: $commentRestriction, commentsOffByAccount: $commentsOffByAccount, myReaction: $myReaction, reactionSummary: $reactionSummary, card: $card, files: $files, quotedPost: $quotedPost, quoteCount: $quoteCount, canQuote: $canQuote, idea: $idea)';
}


}

/// @nodoc
abstract mixin class _$FeedPostModelCopyWith<$Res> implements $FeedPostModelCopyWith<$Res> {
  factory _$FeedPostModelCopyWith(_FeedPostModel value, $Res Function(_FeedPostModel) _then) = __$FeedPostModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String authorId, String authorUsername, String? authorDisplayName, String? authorAvatarUrl, bool authorIsVerified, String body, String? sentiment,@JsonKey(fromJson: attachmentsFromJson) List<AttachmentModel> attachments, int likeCount, int commentCount, List<String> stockCodes, bool likedByMe, PollModel? poll, DateTime? editedAt, DateTime createdAt, String cursor, bool? isBookmarked, List<String>? hashtags, bool? isBot, bool? authorIsOfficial, String? moderationStatus, Map<String, dynamic>? topComment, bool? canComment, String? commentAudience, String? commentRestriction, bool? commentsOffByAccount, String? myReaction, Object? reactionSummary,@JsonKey(readValue: readPostAttachments, fromJson: infoCardFromAttachments, includeToJson: false) PostInfoCard? card,@JsonKey(readValue: readPostAttachments, fromJson: postFilesFromAttachments, includeToJson: false) List<Attachment> files, Map<String, dynamic>? quotedPost, int? quoteCount, bool? canQuote, Map<String, dynamic>? idea
});


@override $PollModelCopyWith<$Res>? get poll;

}
/// @nodoc
class __$FeedPostModelCopyWithImpl<$Res>
    implements _$FeedPostModelCopyWith<$Res> {
  __$FeedPostModelCopyWithImpl(this._self, this._then);

  final _FeedPostModel _self;
  final $Res Function(_FeedPostModel) _then;

/// Create a copy of FeedPostModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? authorId = null,Object? authorUsername = null,Object? authorDisplayName = freezed,Object? authorAvatarUrl = freezed,Object? authorIsVerified = null,Object? body = null,Object? sentiment = freezed,Object? attachments = null,Object? likeCount = null,Object? commentCount = null,Object? stockCodes = null,Object? likedByMe = null,Object? poll = freezed,Object? editedAt = freezed,Object? createdAt = null,Object? cursor = null,Object? isBookmarked = freezed,Object? hashtags = freezed,Object? isBot = freezed,Object? authorIsOfficial = freezed,Object? moderationStatus = freezed,Object? topComment = freezed,Object? canComment = freezed,Object? commentAudience = freezed,Object? commentRestriction = freezed,Object? commentsOffByAccount = freezed,Object? myReaction = freezed,Object? reactionSummary = freezed,Object? card = freezed,Object? files = null,Object? quotedPost = freezed,Object? quoteCount = freezed,Object? canQuote = freezed,Object? idea = freezed,}) {
  return _then(_FeedPostModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,authorUsername: null == authorUsername ? _self.authorUsername : authorUsername // ignore: cast_nullable_to_non_nullable
as String,authorDisplayName: freezed == authorDisplayName ? _self.authorDisplayName : authorDisplayName // ignore: cast_nullable_to_non_nullable
as String?,authorAvatarUrl: freezed == authorAvatarUrl ? _self.authorAvatarUrl : authorAvatarUrl // ignore: cast_nullable_to_non_nullable
as String?,authorIsVerified: null == authorIsVerified ? _self.authorIsVerified : authorIsVerified // ignore: cast_nullable_to_non_nullable
as bool,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,sentiment: freezed == sentiment ? _self.sentiment : sentiment // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<AttachmentModel>,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,stockCodes: null == stockCodes ? _self._stockCodes : stockCodes // ignore: cast_nullable_to_non_nullable
as List<String>,likedByMe: null == likedByMe ? _self.likedByMe : likedByMe // ignore: cast_nullable_to_non_nullable
as bool,poll: freezed == poll ? _self.poll : poll // ignore: cast_nullable_to_non_nullable
as PollModel?,editedAt: freezed == editedAt ? _self.editedAt : editedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,cursor: null == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as String,isBookmarked: freezed == isBookmarked ? _self.isBookmarked : isBookmarked // ignore: cast_nullable_to_non_nullable
as bool?,hashtags: freezed == hashtags ? _self._hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<String>?,isBot: freezed == isBot ? _self.isBot : isBot // ignore: cast_nullable_to_non_nullable
as bool?,authorIsOfficial: freezed == authorIsOfficial ? _self.authorIsOfficial : authorIsOfficial // ignore: cast_nullable_to_non_nullable
as bool?,moderationStatus: freezed == moderationStatus ? _self.moderationStatus : moderationStatus // ignore: cast_nullable_to_non_nullable
as String?,topComment: freezed == topComment ? _self._topComment : topComment // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,canComment: freezed == canComment ? _self.canComment : canComment // ignore: cast_nullable_to_non_nullable
as bool?,commentAudience: freezed == commentAudience ? _self.commentAudience : commentAudience // ignore: cast_nullable_to_non_nullable
as String?,commentRestriction: freezed == commentRestriction ? _self.commentRestriction : commentRestriction // ignore: cast_nullable_to_non_nullable
as String?,commentsOffByAccount: freezed == commentsOffByAccount ? _self.commentsOffByAccount : commentsOffByAccount // ignore: cast_nullable_to_non_nullable
as bool?,myReaction: freezed == myReaction ? _self.myReaction : myReaction // ignore: cast_nullable_to_non_nullable
as String?,reactionSummary: freezed == reactionSummary ? _self.reactionSummary : reactionSummary ,card: freezed == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as PostInfoCard?,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<Attachment>,quotedPost: freezed == quotedPost ? _self._quotedPost : quotedPost // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,quoteCount: freezed == quoteCount ? _self.quoteCount : quoteCount // ignore: cast_nullable_to_non_nullable
as int?,canQuote: freezed == canQuote ? _self.canQuote : canQuote // ignore: cast_nullable_to_non_nullable
as bool?,idea: freezed == idea ? _self._idea : idea // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

/// Create a copy of FeedPostModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PollModelCopyWith<$Res>? get poll {
    if (_self.poll == null) {
    return null;
  }

  return $PollModelCopyWith<$Res>(_self.poll!, (value) {
    return _then(_self.copyWith(poll: value));
  });
}
}


/// @nodoc
mixin _$PostRowModel {

 String get id; String get authorId; String get body; int get likeCount; int get commentCount; DateTime? get deletedAt; DateTime get createdAt; List<Object?> get attachments; String? get commentAudience; Object? get reactionSummary;
/// Create a copy of PostRowModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostRowModelCopyWith<PostRowModel> get copyWith => _$PostRowModelCopyWithImpl<PostRowModel>(this as PostRowModel, _$identity);

  /// Serializes this PostRowModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PostRowModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostRowModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.authorId, _this.authorId) || other.authorId == _this.authorId)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.likeCount, _this.likeCount) || other.likeCount == _this.likeCount)&&(identical(other.commentCount, _this.commentCount) || other.commentCount == _this.commentCount)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments)&&(identical(other.commentAudience, _this.commentAudience) || other.commentAudience == _this.commentAudience)&&const DeepCollectionEquality().equals(other.reactionSummary, _this.reactionSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PostRowModel;
  return Object.hash(runtimeType,_this.id,_this.authorId,_this.body,_this.likeCount,_this.commentCount,_this.deletedAt,_this.createdAt,const DeepCollectionEquality().hash(_this.attachments),_this.commentAudience,const DeepCollectionEquality().hash(_this.reactionSummary));
}

@override
String toString() {
  final _this = this as PostRowModel;
  return 'PostRowModel(id: ${_this.id}, authorId: ${_this.authorId}, body: ${_this.body}, likeCount: ${_this.likeCount}, commentCount: ${_this.commentCount}, deletedAt: ${_this.deletedAt}, createdAt: ${_this.createdAt}, attachments: ${_this.attachments}, commentAudience: ${_this.commentAudience}, reactionSummary: ${_this.reactionSummary})';
}


}

/// @nodoc
abstract mixin class $PostRowModelCopyWith<$Res>  {
  factory $PostRowModelCopyWith(PostRowModel value, $Res Function(PostRowModel) _then) = _$PostRowModelCopyWithImpl;
@useResult
$Res call({
 String id, String authorId, String body, int likeCount, int commentCount, DateTime? deletedAt, DateTime createdAt, List<Object?> attachments, String? commentAudience, Object? reactionSummary
});




}
/// @nodoc
class _$PostRowModelCopyWithImpl<$Res>
    implements $PostRowModelCopyWith<$Res> {
  _$PostRowModelCopyWithImpl(this._self, this._then);

  final PostRowModel _self;
  final $Res Function(PostRowModel) _then;

/// Create a copy of PostRowModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? authorId = null,Object? body = null,Object? likeCount = null,Object? commentCount = null,Object? deletedAt = freezed,Object? createdAt = null,Object? attachments = null,Object? commentAudience = freezed,Object? reactionSummary = freezed,}) {
  return _then(PostRowModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<Object?>,commentAudience: freezed == commentAudience ? _self.commentAudience : commentAudience // ignore: cast_nullable_to_non_nullable
as String?,reactionSummary: freezed == reactionSummary ? _self.reactionSummary : reactionSummary ,
  ));
}

}


/// Adds pattern-matching-related methods to [PostRowModel].
extension PostRowModelPatterns on PostRowModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostRowModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostRowModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostRowModel value)  $default,){
final _that = this;
switch (_that) {
case _PostRowModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostRowModel value)?  $default,){
final _that = this;
switch (_that) {
case _PostRowModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String authorId,  String body,  int likeCount,  int commentCount,  DateTime? deletedAt,  DateTime createdAt,  List<Object?> attachments,  String? commentAudience,  Object? reactionSummary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostRowModel() when $default != null:
return $default(_that.id,_that.authorId,_that.body,_that.likeCount,_that.commentCount,_that.deletedAt,_that.createdAt,_that.attachments,_that.commentAudience,_that.reactionSummary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String authorId,  String body,  int likeCount,  int commentCount,  DateTime? deletedAt,  DateTime createdAt,  List<Object?> attachments,  String? commentAudience,  Object? reactionSummary)  $default,) {final _that = this;
switch (_that) {
case _PostRowModel():
return $default(_that.id,_that.authorId,_that.body,_that.likeCount,_that.commentCount,_that.deletedAt,_that.createdAt,_that.attachments,_that.commentAudience,_that.reactionSummary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String authorId,  String body,  int likeCount,  int commentCount,  DateTime? deletedAt,  DateTime createdAt,  List<Object?> attachments,  String? commentAudience,  Object? reactionSummary)?  $default,) {final _that = this;
switch (_that) {
case _PostRowModel() when $default != null:
return $default(_that.id,_that.authorId,_that.body,_that.likeCount,_that.commentCount,_that.deletedAt,_that.createdAt,_that.attachments,_that.commentAudience,_that.reactionSummary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PostRowModel implements PostRowModel {
  const _PostRowModel({required this.id, required this.authorId, this.body = '', this.likeCount = 0, this.commentCount = 0, this.deletedAt, required this.createdAt,  List<Object?> attachments = const <Object?>[], this.commentAudience, this.reactionSummary}): _attachments = attachments;
  factory _PostRowModel.fromJson(Map<String, dynamic> json) => _$PostRowModelFromJson(json);

@override final  String id;
@override final  String authorId;
@override@JsonKey() final  String body;
@override@JsonKey() final  int likeCount;
@override@JsonKey() final  int commentCount;
@override final  DateTime? deletedAt;
@override final  DateTime createdAt;
 final  List<Object?> _attachments;
@override@JsonKey() List<Object?> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}

@override final  String? commentAudience;
@override final  Object? reactionSummary;

/// Create a copy of PostRowModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostRowModelCopyWith<_PostRowModel> get copyWith => __$PostRowModelCopyWithImpl<_PostRowModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PostRowModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostRowModel&&(identical(other.id, id) || other.id == id)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.body, body) || other.body == body)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.attachments, _attachments)&&(identical(other.commentAudience, commentAudience) || other.commentAudience == commentAudience)&&const DeepCollectionEquality().equals(other.reactionSummary, reactionSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,authorId,body,likeCount,commentCount,deletedAt,createdAt,const DeepCollectionEquality().hash(_attachments),commentAudience,const DeepCollectionEquality().hash(reactionSummary));
}

@override
String toString() {
    return 'PostRowModel(id: $id, authorId: $authorId, body: $body, likeCount: $likeCount, commentCount: $commentCount, deletedAt: $deletedAt, createdAt: $createdAt, attachments: $attachments, commentAudience: $commentAudience, reactionSummary: $reactionSummary)';
}


}

/// @nodoc
abstract mixin class _$PostRowModelCopyWith<$Res> implements $PostRowModelCopyWith<$Res> {
  factory _$PostRowModelCopyWith(_PostRowModel value, $Res Function(_PostRowModel) _then) = __$PostRowModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String authorId, String body, int likeCount, int commentCount, DateTime? deletedAt, DateTime createdAt, List<Object?> attachments, String? commentAudience, Object? reactionSummary
});




}
/// @nodoc
class __$PostRowModelCopyWithImpl<$Res>
    implements _$PostRowModelCopyWith<$Res> {
  __$PostRowModelCopyWithImpl(this._self, this._then);

  final _PostRowModel _self;
  final $Res Function(_PostRowModel) _then;

/// Create a copy of PostRowModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? authorId = null,Object? body = null,Object? likeCount = null,Object? commentCount = null,Object? deletedAt = freezed,Object? createdAt = null,Object? attachments = null,Object? commentAudience = freezed,Object? reactionSummary = freezed,}) {
  return _then(_PostRowModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<Object?>,commentAudience: freezed == commentAudience ? _self.commentAudience : commentAudience // ignore: cast_nullable_to_non_nullable
as String?,reactionSummary: freezed == reactionSummary ? _self.reactionSummary : reactionSummary ,
  ));
}


}

// dart format on
