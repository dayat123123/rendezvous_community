import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logging/logging.dart';
import 'package:rendezvous_community/src/core/error/community_exception.dart';
import 'package:rendezvous_community/src/core/error/error_mapper.dart';
import 'package:rendezvous_community/src/core/logging/community_logger.dart';
import 'package:rendezvous_community/src/core/text/social_text_parser.dart';
import 'package:rendezvous_community/src/features/drafts/domain/entities/post_draft.dart';
import 'package:rendezvous_community/src/features/drafts/domain/services/community_drafts.dart';
import 'package:rendezvous_community/src/features/feed/domain/entities/comment_audience.dart';
import 'package:rendezvous_community/src/features/feed/domain/entities/post.dart';
import 'package:rendezvous_community/src/features/feed/domain/entities/quoted_post.dart';
import 'package:rendezvous_community/src/features/feed/domain/repositories/feed_repository.dart';
import 'package:rendezvous_community/src/features/idea/domain/entities/post_idea.dart';
import 'package:rendezvous_community/src/features/idea/domain/repositories/idea_repository.dart';
import 'package:rendezvous_community/src/features/legal/domain/services/consent_gate.dart';
import 'package:rendezvous_community/src/features/media/domain/repositories/media_repository.dart';
import 'package:rendezvous_community/src/features/poll/domain/entities/poll.dart';
import 'package:rendezvous_community/src/shared/domain/entities/attachment.dart';
import 'package:uuid/uuid.dart';

part 'compose_cubit.freezed.dart';

const maxPostLength = 2000;
const maxPostImages = 4;
const maxImageBytes = 5 * 1024 * 1024;

const _uuid = Uuid();

@freezed
abstract class ComposeState with _$ComposeState {
  const factory ComposeState({
    Sentiment? sentiment,
    @Default(<Attachment>[]) List<Attachment> attachments,
    PollDraft? poll,
    @Default(false) bool uploading,
    @Default(false) bool submitting,
    Object? error,
    @Default(0) int errorId,
    DraftSyncStatus? draftStatus,
    @Default(0) int draftNoticeId,
    String? restoredBody,
    CommentAudience? commentAudience,
    CommentAudience? defaultCommentAudience,
    @Default(false) bool commentsAllOff,
    QuotedPost? quoted,
    IdeaDraft? idea,
    IdeaConfig? ideaConfig,
    @Default(<String>[]) List<String> bodyStocks,
  }) = _ComposeState;

  const ComposeState._();

  bool get busy => submitting || uploading;

  bool get canChooseCommentAudience => defaultCommentAudience != null;

  CommentAudience get effectiveCommentAudience => commentAudience ?? defaultCommentAudience ?? CommentAudience.everyone;

  bool get canAddImage => poll == null && attachments.length < maxPostImages;

  bool get canAddPoll => quoted == null && poll == null && idea == null && attachments.isEmpty;

  bool get ideaAvailable => quoted == null && (ideaConfig?.canCreate ?? false) && ideaConfig!.horizons.isNotEmpty;

  bool get canAddIdea => ideaAvailable && poll == null && idea == null;

  Sentiment? get effectiveSentiment => idea?.direction.sentiment ?? sentiment;

  bool get ideaStockMismatch {
    final code = idea?.code;
    return code != null && code.isNotEmpty && bodyStocks.isNotEmpty && !bodyStocks.contains(code);
  }
}

class ComposeCubit extends Cubit<ComposeState> {
  ComposeCubit({
    required this._feed,
    required this._media,
    this._consent,
    this._drafts,
    this._isIndex,
    this.allowIdea = true,
    PostDraft? draft,
    QuotedPost? quoted,
    this.draftDelay = const Duration(milliseconds: 1500),
  }) : _clientId = quoted == null ? draft?.clientDraftId ?? _uuid.v4() : _uuid.v4(),
       _body = quoted == null ? draft?.body ?? '' : '',
       _draft = quoted == null ? draft : null,
       super(
         quoted == null
             ? ComposeState(sentiment: draft?.sentiment, attachments: draft?.attachments ?? const [], poll: draft?.poll)
             : ComposeState(quoted: quoted),
       );

  final FeedRepository _feed;
  final MediaRepository _media;
  final ConsentGate? _consent;
  final CommunityDrafts? _drafts;
  final bool Function(String code)? _isIndex;
  final bool allowIdea;
  final Duration draftDelay;
  String _clientId;
  String _body;
  PostDraft? _draft;
  Timer? _draftTimer;
  bool _draftDirty = false;

  String get clientDraftId => _clientId;

  bool get hasDrafts => _drafts != null;

  void bodyChanged(String text) {
    if (text == _body) return;
    _body = text;
    seedStocks(text);
    _scheduleDraft();
  }

  void seedStocks(String text) {
    final stocks = _stocksIn(text);
    if (isClosed || listEquals(stocks, state.bodyStocks)) return;
    emit(state.copyWith(bodyStocks: stocks));
  }

  @override
  void onChange(Change<ComposeState> change) {
    super.onChange(change);
    final before = change.currentState;
    final after = change.nextState;
    if (after.submitting || before.submitting) return;
    if (before.sentiment != after.sentiment || before.attachments != after.attachments || before.poll != after.poll) {
      _scheduleDraft();
    }
  }

  void _scheduleDraft() {
    if (_drafts == null || state.quoted != null) return;
    _draftDirty = true;
    _draftTimer?.cancel();
    _draftTimer = Timer(draftDelay, () => unawaited(saveDraft()));
  }

  Future<void> saveDraft() async {
    final drafts = _drafts;
    _draftTimer?.cancel();
    if (drafts == null || !_draftDirty || state.quoted != null) return;
    _draftDirty = false;
    final draft = PostDraft(
      clientDraftId: _clientId,
      body: lowercaseMentions(_body.trim()),
      sentiment: state.sentiment,
      stocks: extractCashtags(_body).take(10).toList(),
      attachments: state.attachments,
      poll: state.poll,
      updatedAt: drafts.now(),
      serverUpdatedAt: _draft?.serverUpdatedAt,
    );
    if (draft.isEmpty) {
      if (_draft != null) await drafts.delete(_clientId);
      _draft = null;
      return;
    }
    final result = await drafts.save(draft);
    _draft = result.draft;
    if (isClosed) return;
    final replaced = result.status == DraftSyncStatus.replaced;
    if (replaced) _body = result.draft.body;
    final notify = replaced || result.status == DraftSyncStatus.limitReached;
    emit(
      state.copyWith(
        draftStatus: result.status,
        draftNoticeId: notify ? state.draftNoticeId + 1 : state.draftNoticeId,
        restoredBody: replaced ? result.draft.body : null,
        sentiment: replaced ? result.draft.sentiment : state.sentiment,
        attachments: replaced ? result.draft.attachments : state.attachments,
        poll: replaced ? result.draft.poll : state.poll,
      ),
    );
    if (replaced) _draftDirty = false;
  }

  @override
  Future<void> close() {
    if (_draftTimer?.isActive ?? false) unawaited(saveDraft());
    _draftTimer?.cancel();
    return super.close();
  }

  void setSentiment(Sentiment? sentiment) {
    final idea = state.idea;
    if (idea == null) return emit(state.copyWith(sentiment: sentiment));
    final direction = switch (sentiment) {
      Sentiment.bullish => IdeaDirection.bullish,
      Sentiment.bearish => IdeaDirection.bearish,
      _ => null,
    };
    if (direction != null) emit(state.copyWith(idea: idea.copyWith(direction: direction)));
  }

  Future<void> loadIdeaConfig() async {
    final feed = _feed;
    if (!allowIdea || feed is! IdeaRepository || state.quoted != null || state.ideaConfig != null) return;
    try {
      final config = await (feed as IdeaRepository).ideaConfig();
      if (!isClosed) emit(state.copyWith(ideaConfig: config));
    } catch (e) {
      final mapped = mapError(e);
      CommunityLoggers.feed.event(
        Level.INFO,
        'Ideas are unavailable in the composer',
        fields: {'kind': mapped.kind, 'code': mapped.code},
      );
    }
  }

  void addIdea({String? stockCode}) {
    if (!state.canAddIdea) return;
    final horizons = state.ideaConfig!.horizons;
    final code = stockCode ?? state.bodyStocks.firstOrNull ?? _stocksIn(_body).firstOrNull ?? '';
    final direction = state.sentiment == Sentiment.bearish ? IdeaDirection.bearish : IdeaDirection.bullish;
    emit(
      state.copyWith(
        idea: IdeaDraft(stockCode: code.toUpperCase(), direction: direction, horizonDays: horizons.first),
      ),
    );
  }

  bool _indexCode(String code) => _isIndex?.call(code) ?? false;

  List<String> _stocksIn(String text) => {
    for (final code in extractCashtags(text))
      if (!_indexCode(code)) code.toUpperCase(),
  }.toList();

  void updateIdea(IdeaDraft idea) {
    if (state.idea != null) emit(state.copyWith(idea: idea));
  }

  void removeIdea() => emit(state.copyWith(idea: null));

  Future<void> loadCommentAudience() async {
    final feed = _feed;
    if (feed is! CommentControlRepository || state.defaultCommentAudience != null) return;
    try {
      final settings = feed is CommentSettingsRepository
          ? await (feed as CommentSettingsRepository).getCommentSettings()
          : CommentSettings(audience: await feed.getCommentAudience());
      if (!isClosed) {
        emit(state.copyWith(defaultCommentAudience: settings.audience, commentsAllOff: settings.allOff));
      }
    } catch (e) {
      final mapped = mapError(e);
      CommunityLoggers.feed.event(
        Level.INFO,
        'Comment controls are unavailable in the composer',
        fields: {'kind': mapped.kind, 'code': mapped.code},
      );
    }
  }

  void setCommentAudience(CommentAudience audience) {
    if (state.canChooseCommentAudience && !state.commentsAllOff) emit(state.copyWith(commentAudience: audience));
  }

  Future<void> addImage(Uint8List bytes, String mimeType) async {
    if (!state.canAddImage) {
      return _fail(const CommunityException(CommunityErrorKind.invalidInput, code: 'too_many_images'));
    }
    if (bytes.length > maxImageBytes) {
      return _fail(const CommunityException(CommunityErrorKind.invalidInput, code: 'file_too_large'));
    }
    emit(state.copyWith(uploading: true));
    try {
      final attachment = await _media.uploadPostImage(bytes, mimeType: mimeType);
      if (!isClosed) emit(state.copyWith(uploading: false, attachments: [...state.attachments, attachment]));
    } catch (e) {
      if (!isClosed) emit(state.copyWith(uploading: false));
      _fail(e);
    }
  }

  void removeImage(Attachment attachment) => emit(
    state.copyWith(
      attachments: [
        for (final a in state.attachments)
          if (a != attachment) a,
      ],
    ),
  );

  void addPoll() {
    if (state.canAddPoll) emit(state.copyWith(poll: const PollDraft()));
  }

  void removePoll() => emit(state.copyWith(poll: null));

  void setPollOption(int index, String value) {
    final poll = state.poll;
    if (poll == null || index >= poll.options.length) return;
    emit(state.copyWith(poll: poll.copyWith(options: [...poll.options]..[index] = value)));
  }

  void addPollOption() {
    final poll = state.poll;
    if (poll == null || poll.options.length >= PollDraft.maxOptions) return;
    emit(state.copyWith(poll: poll.copyWith(options: [...poll.options, ''])));
  }

  void removePollOption(int index) {
    final poll = state.poll;
    if (poll == null || poll.options.length <= PollDraft.minOptions) return;
    emit(state.copyWith(poll: poll.copyWith(options: [...poll.options]..removeAt(index))));
  }

  void setPollDuration(PollDuration duration) {
    final poll = state.poll;
    if (poll != null) emit(state.copyWith(poll: poll.copyWith(duration: duration)));
  }

  Future<Post?> submit(String body) async {
    final text = lowercaseMentions(body.trim());
    if (text.isEmpty || state.busy) return null;
    final poll = state.poll;
    if (poll != null && !poll.isValid) {
      _fail(const CommunityException(CommunityErrorKind.invalidInput, code: 'invalid_poll_draft'));
      return null;
    }
    final idea = state.idea;
    if (idea != null && !idea.isValid) {
      _fail(const CommunityException(CommunityErrorKind.invalidInput, code: 'invalid_idea_draft'));
      return null;
    }
    if (idea != null && _indexCode(idea.code)) {
      _fail(const CommunityException(CommunityErrorKind.invalidInput, code: 'idea_index_not_allowed'));
      return null;
    }
    if (idea != null && state.copyWith(bodyStocks: _stocksIn(text)).ideaStockMismatch) {
      _fail(const CommunityException(CommunityErrorKind.invalidInput, code: 'idea_stock_mismatch'));
      return null;
    }
    emit(state.copyWith(submitting: true));
    try {
      final feed = _feed;
      final audience = state.canChooseCommentAudience && !state.commentsAllOff ? state.commentAudience : null;
      final quoted = state.quoted;
      if (quoted != null && feed is! QuoteRepository) {
        throw const CommunityException(CommunityErrorKind.invalidInput, code: 'quote_unsupported');
      }
      if (idea != null && feed is! IdeaRepository) {
        throw const CommunityException(CommunityErrorKind.invalidInput, code: 'ideas_disabled');
      }
      final post = await _consent.guard(
        () => idea != null
            ? (feed as IdeaRepository).createIdeaPost(
                body: withCashtag(text, idea.code),
                idea: idea,
                attachments: state.attachments,
                clientId: _clientId,
                commentAudience: audience,
              )
            : quoted != null
            ? (feed as QuoteRepository).createQuote(
                quotedPostId: quoted.id,
                body: text,
                sentiment: state.sentiment,
                attachments: state.attachments,
                clientId: _clientId,
                commentAudience: audience,
              )
            : feed is CommentControlRepository && audience != null
            ? feed.createPost(
                body: text,
                sentiment: state.sentiment,
                attachments: state.attachments,
                poll: poll,
                clientId: _clientId,
                commentAudience: audience,
              )
            : feed.createPost(
                body: text,
                sentiment: state.sentiment,
                attachments: state.attachments,
                poll: poll,
                clientId: _clientId,
              ),
      );
      _draftTimer?.cancel();
      _draftDirty = false;
      await _drafts?.published(_clientId);
      _draft = null;
      _body = '';
      _clientId = _uuid.v4();
      final held = {for (final a in state.attachments.where((a) => a.held)) a.path};
      if (!isClosed) {
        emit(
          ComposeState(
            defaultCommentAudience: state.defaultCommentAudience,
            commentsAllOff: state.commentsAllOff,
            quoted: state.quoted,
            ideaConfig: idea == null
                ? state.ideaConfig
                : state.ideaConfig?.copyWith(openCount: state.ideaConfig!.openCount + 1),
          ),
        );
      }
      return held.isEmpty
          ? post
          : post.copyWith(
              attachments: [for (final a in post.attachments) held.contains(a.path) ? a.copyWith(held: true) : a],
            );
    } catch (e) {
      if (!isClosed) emit(state.copyWith(submitting: false));
      _fail(e);
      return null;
    }
  }

  void _fail(Object error) {
    if (!isClosed) emit(state.copyWith(error: error, errorId: state.errorId + 1));
  }
}

String withCashtag(String body, String code) {
  if (extractCashtags(body).any((c) => c.toUpperCase() == code)) return body;
  return '$body \$$code';
}
