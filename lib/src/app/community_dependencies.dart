import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:rendezvous_community/src/features/chat/domain/repositories/chat_repository.dart';
import 'package:rendezvous_community/src/features/config/domain/entities/client_config.dart';
import 'package:rendezvous_community/src/features/feed/domain/repositories/feed_repository.dart';
import 'package:rendezvous_community/src/features/media/domain/repositories/media_repository.dart';
import 'package:rendezvous_community/src/features/moderation/domain/repositories/moderation_repository.dart';
import 'package:rendezvous_community/src/features/notifications/domain/repositories/notification_repository.dart';
import 'package:rendezvous_community/src/features/poll/domain/repositories/poll_repository.dart';
import 'package:rendezvous_community/src/features/post/domain/repositories/comment_repository.dart';
import 'package:rendezvous_community/src/features/profile/domain/repositories/profile_repository.dart';
import 'package:rendezvous_community/src/features/stocks/domain/entities/stock_info.dart';
import 'package:rendezvous_community/src/features/stocks/domain/entities/stock_suggestion.dart';
import 'package:rendezvous_community/src/features/stocks/domain/repositories/stock_repository.dart';
import 'package:rendezvous_community/src/shared/domain/entities/user.dart';

typedef CommunityStockTapCallback = void Function(BuildContext context, String stockCode);

typedef CommunityUserTapCallback = void Function(BuildContext context, UserSummary user);

typedef CommunityPostTapCallback = void Function(BuildContext context, String postId);

typedef CommunityThreadTapCallback = void Function(BuildContext context, String postId, String rootCommentId);

typedef CommunityRoomTapCallback = FutureOr<void> Function(BuildContext context, String roomId);

typedef CommunityHashtagTapCallback = void Function(BuildContext context, String tag);

typedef CommunityHostNotificationTapCallback = void Function(BuildContext context, Map<String, Object?> data);

typedef CommunityStockSearch = Future<List<StockSuggestion>> Function(String query);

typedef CommunityStockInfoProvider = CommunityStockInfo? Function(String stockCode);

typedef CommunityOfficialContactCallback = void Function(BuildContext context, UserSummary user);

typedef CommunityBannerLinkCallback = FutureOr<bool> Function(BuildContext context, Uri uri, CommunityBanner banner);

class CommunityCallbacks {
  const CommunityCallbacks({
    this.onStockTap,
    this.onIndexTap,
    this.onUserTap,
    this.onPostTap,
    this.onThreadTap,
    this.onRoomTap,
    this.stockSearch,
    this.onHashtagTap,
    this.onHostNotificationTap,
    this.stockInfo,
    this.onBannerLink,
    this.chatStockCards = true,
    this.postDrafts = true,
    this.onOfficialContact,
  });

  final CommunityStockTapCallback? onStockTap;
  final CommunityStockTapCallback? onIndexTap;
  final CommunityUserTapCallback? onUserTap;
  final CommunityPostTapCallback? onPostTap;
  final CommunityThreadTapCallback? onThreadTap;
  final CommunityRoomTapCallback? onRoomTap;
  final CommunityStockSearch? stockSearch;
  final CommunityHashtagTapCallback? onHashtagTap;
  final CommunityHostNotificationTapCallback? onHostNotificationTap;
  final CommunityStockInfoProvider? stockInfo;
  final CommunityBannerLinkCallback? onBannerLink;
  final bool chatStockCards;
  final bool postDrafts;
  final CommunityOfficialContactCallback? onOfficialContact;
}

abstract interface class CommunityDependencies {
  FeedRepository get feed;
  CommentRepository get comments;
  PollRepository get polls;
  ProfileRepository get profiles;
  StockRepository get stocks;
  ChatRepository get chat;
  NotificationRepository get notifications;
  ModerationRepository get moderation;
  MediaRepository get media;
  CommunityCallbacks get callbacks;

  UserSummary? get currentUser;

  Future<UserSummary> ensureSignedIn();
}
