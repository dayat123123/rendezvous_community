import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:rendezvous_community/src/app/community_host.dart';
import 'package:rendezvous_community/src/core/error/community_exception.dart';
import 'package:rendezvous_community/src/core/error/error_mapper.dart';
import 'package:rendezvous_community/src/features/chat/domain/entities/share_target.dart';
import 'package:rendezvous_community/src/features/feed/domain/entities/post_info_card.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/gen/community_localizations.dart';

export 'gen/community_localizations.dart';

const List<LocalizationsDelegate<dynamic>> communityLocalizationsDelegates = [
  ...CommunityLocalizations.localizationsDelegates,
  ...GlobalMaterialLocalizations.delegates,
];

extension CommunityL10nContext on BuildContext {
  CommunityLocalizations get communityL10n =>
      CommunityLocalizations.of(this) ?? lookupCommunityLocalizations(const Locale('id'));
}

extension CommunityShareTargetText on CommunityLocalizations {
  String shareTargetReason(ShareTargetReason reason) => switch (reason) {
    ShareTargetReason.dmNotAllowed => shareReasonDmNotAllowed,
    ShareTargetReason.cannotSend || ShareTargetReason.other => shareReasonCannotSend,
    ShareTargetReason.groupAdminsOnly => shareReasonAdminsOnly,
    ShareTargetReason.roomDisabled => shareReasonRoomDisabled,
    ShareTargetReason.messageRequest => shareReasonMessageRequest,
  };
}

extension CommunityInfoCardText on CommunityLocalizations {
  String? infoCardBadge(PostInfoCard card) => card.source == InfoCardSource.research
      ? infoCardAutoSummary
      : card.documentFor(localeName.split('_').first).badge;
}

extension CommunityErrorText on CommunityLocalizations {
  String errorMessage(Object error, {CommunityHost? host}) {
    final mapped = mapError(error);
    return switch (mapped.code) {
      'poll_closed' => errorPollClosed,
      'already_voted' => errorAlreadyVoted,
      'own_poll' => errorOwnPoll,
      'invalid_poll' ||
      'invalid_poll_options' ||
      'invalid_poll_option' ||
      'duplicate_poll_option' ||
      'invalid_poll_duration' ||
      'poll_with_attachments' => errorInvalidPoll,
      'duplicate_content' => errorDuplicateContent,
      'user_muted' => errorUserMuted,
      'comments_off' => errorCommentsOff,
      'share_links_disabled' => errorShareLinksDisabled,
      'profile_not_found' => profileNotFound,
      'ideas_disabled' => errorIdeasDisabled,
      'invalid_idea' || 'invalid_idea_direction' || 'invalid_idea_horizon' || 'invalid_idea_stock' => errorInvalidIdea,
      'invalid_idea_draft' => ideaInvalidDraft,
      'idea_stock_mismatch' => errorIdeaStockMismatch,
      'invalid_idea_price' => errorInvalidIdeaPrice,
      'invalid_idea_levels' => ideaLevelsError(mapped.message),
      'idea_index_not_allowed' => errorIdeaIndexNotAllowed,
      'idea_stock_not_mentioned' => errorIdeaStockNotMentioned,
      'idea_new_account' => errorIdeaNewAccount,
      'idea_stock_excluded' => errorIdeaStockExcluded,
      'idea_special_board' => errorIdeaSpecialBoard,
      'idea_unknown_stock' => errorIdeaUnknownStock,
      'idea_limit' => _limit(mapped, 'max', errorIdeaLimitMax, errorIdeaLimit),
      'idea_not_found' => errorIdeaNotFound,
      'idea_own' => errorIdeaOwn,
      'idea_finished' => errorIdeaFinished,
      'idea_follow_limit' => _limit(mapped, 'max', errorIdeaFollowLimitMax, errorIdeaFollowLimit),
      'price_alerts_disabled' => errorPriceAlertsDisabled,
      'invalid_price_alert' ||
      'invalid_alert_stock' ||
      'invalid_alert_kind' ||
      'invalid_alert_direction' => errorInvalidPriceAlert,
      'alert_index_not_allowed' => errorAlertIndexNotAllowed,
      'alert_stock_excluded' => errorAlertStockExcluded,
      'invalid_alert_price' => errorInvalidAlertPrice,
      'invalid_alert_percent' => errorInvalidAlertPercent,
      'alert_ref_required' => errorAlertRefRequired,
      'invalid_alert_ref' => errorInvalidAlertRef,
      'invalid_alert_expiry' => errorInvalidAlertExpiry,
      'invalid_alert_note' => errorInvalidAlertNote,
      'alert_already_met' => alertAlreadyMet(mapped.message),
      'risk_outdated' => errorRiskOutdated,
      'terms_outdated' => errorTermsOutdated,
      'cannot_subscribe' => errorCannotSubscribe,
      'subscription_not_found' => errorSubscriptionNotFound,
      'not_eligible' => errorNotEligible,
      'already_applied' => errorAlreadyApplied,
      'confirmation_required' => errorConfirmationRequired,
      'comment_not_found' => errorCommentNotFound,
      'too_many_links' => _limit(mapped, 'max', errorTooManyLinksMax, errorTooManyLinks),
      'too_many_mentions' => _limit(mapped, 'max', errorTooManyMentionsMax, errorTooManyMentions),
      'too_many_stock_tags' => _limit(mapped, 'max', errorTooManyStockTagsMax, errorTooManyStockTags),
      'subscription_limit' => _limit(mapped, 'max', errorSubscriptionLimitMax, errorSubscriptionLimit),
      'price_alert_limit' => _limit(mapped, 'max', errorPriceAlertLimitMax, errorPriceAlertLimit),
      'price_alert_stock_limit' => _limit(mapped, 'max', errorPriceAlertStockLimitMax, errorPriceAlertStockLimit),
      'price_alert_stocks_limit' => _limit(mapped, 'max', errorPriceAlertStocksLimitMax, errorPriceAlertStocksLimit),
      'price_alert_not_found' => errorPriceAlertNotFound,
      'quoted_post_not_found' => errorQuotedPostNotFound,
      'quote_not_allowed' => errorQuoteNotAllowed,
      'quote_unsupported' => errorQuoteUnsupported,
      'comments_restricted' => errorCommentsRestricted,
      'invalid_comment_audience' => errorInvalidCommentAudience,
      'invalid_comment_setting' => errorInvalidCommentSetting,
      'secret_request_blocked' => errorSecretRequestBlocked,
      'attachment_not_allowed' => errorAttachmentNotAllowed,
      'attachment_too_large' => switch (errorDetails(mapped.message)?['max_bytes']) {
        final num bytes when bytes > 0 => errorAttachmentTooLargeMax(_megabytes(bytes)),
        _ => errorAttachmentTooLarge,
      },
      'attachment_too_long' => _limit(mapped, 'max_seconds', errorAttachmentTooLongMax, errorAttachmentTooLong),
      'kind_disabled' => errorKindDisabled,
      'policy_unavailable' => errorPolicyUnavailable,
      'office_macro' => errorOfficeMacro,
      'office_unsafe' => errorOfficeUnsafe,
      'archive_bomb' => errorArchiveBomb,
      'invalid_text' => errorInvalidText,
      'invalid_video' => errorInvalidVideo,
      'video_too_long' => errorVideoTooLong,
      'malware_detected' => errorMalwareDetected,
      'scanner_unavailable' => errorScannerUnavailable,
      'intake_required' => errorIntakeRequired,
      'invalid_intake_answers' => errorInvalidIntakeAnswers,
      'ticket_active' => errorTicketActive,
      'invalid_rating' || 'invalid_reasons' => errorSurveyChanged,
      'consent_required' => errorConsentRequired,
      'consent_declined' => consentDeclined,
      'unsupported_type' => errorUnsupportedType,
      'file_too_large' => errorFileTooLarge,
      'empty_file' => errorEmptyFile,
      'invalid_image' => errorInvalidImage,
      'image_too_large' => errorImageTooLarge,
      'invalid_pdf' => errorInvalidPdf,
      'pdf_encrypted' => errorPdfEncrypted,
      'pdf_active_content' => errorPdfActiveContent,
      'upload_forbidden' => errorUploadForbidden,
      'too_many_uploads' => errorTooManyUploads,
      'busy' => errorUploadBusy,
      'storage_unavailable' || 'storage_error' || 'media_unavailable' => errorStorageUnavailable,
      'new_account_restricted' => mapped.message == 'link' ? errorNewAccountLink : errorNewAccountImage,
      'link_blocked' => errorLinkBlocked,
      'contact_blocked' => errorContactBlocked,
      'content_blocked' => errorContentBlocked,
      'slow_mode' => switch (mapped.retryAfter) {
        final Duration wait when wait.inSeconds > 0 => errorSlowMode(wait.inSeconds),
        _ => errorSlowModeShort,
      },
      'dm_not_allowed' => errorDmNotAllowed,
      'dm_request_limit' => errorDmRequestLimit,
      'pin_limit' => _limit(mapped, 'max', errorPinLimitMax, errorPinLimit),
      'official_no_dm' => errorOfficialNoDm,
      'group_admins_only' => errorGroupAdminsOnly,
      'group_admins_only_edit' => errorGroupAdminsOnlyEdit,
      'member_not_found' => errorGroupMemberNotFound,
      'social_disabled' => errorSocialDisabled,
      'edit_window_expired' => _limit(mapped, 'minutes', errorEditWindowExpiredMinutes, errorEditWindowExpired),
      'poll_not_editable' => errorPollNotEditable,
      'image_blocked' => errorImageBlocked,
      'classifier_unavailable' || 'moderation_unavailable' => errorImageCheckUnavailable,
      'appeal_exists' => errorAppealExists,
      'appeal_window_closed' => errorAppealWindowClosed,
      'appeal_not_allowed' => errorAppealNotAllowed,
      'invalid_reason' => errorAppealReason,
      'query_too_short' => _limit(mapped, 'min', errorQueryTooShortMin, errorQueryTooShort),
      'query_too_long' => errorQueryTooLong,
      'invalid_query' => errorHelpQuery,
      'article_not_found' => errorHelpArticleNotFound,
      'share_not_allowed' => errorShareNotAllowed,
      'too_many_targets' => _limit(mapped, 'max', errorTooManyTargetsMax, errorTooManyTargets),
      'duplicate_target' => errorDuplicateTarget,
      'blocked' => errorBlockedTarget,
      'not_member' => errorNotMember,
      'user_not_found' => errorUserNotFound,
      'invalid_target' => errorInvalidTarget,
      'reactions_not_supported' => featureUnavailable,
      'post_reactions_unavailable' => errorPostReactionsUnavailable,
      'request_not_found' => errorRequestNotFound,
      'invalid_quiet_hours' => errorInvalidQuietHours,
      'attachment_offline' => errorAttachmentOffline,
      'room_muted' => errorRoomMuted,
      'room_disabled' => errorRoomDisabled,
      'invalid_filter' => errorFeedFilter,
      'cannot_hide_support' => errorCannotHideSupport,
      'not_group' => errorNotGroup,
      'support_message_locked' => errorSupportMessageLocked,
      'not_editable' => errorNotEditable,
      'edit_window_closed' => _limit(mapped, 'minutes', errorEditWindowClosedMinutes, errorEditWindowClosed),
      'not_room_moderator' => errorNotRoomModerator,
      'room_moderator_suspended' => errorRoomModeratorSuspended,
      'protected_account' || 'moderator_target' || 'self_target' => errorRoomModTarget,
      'already_moderated' || 'already_muted' || 'already_escalated' => errorAlreadyModerated,
      'user_banned' => errorUserBanned,
      'account_rejoin_cooldown' => switch (mapped.retryAfter) {
        final Duration wait when wait > Duration.zero => errorRejoinCooldownIn(waitDuration(wait)),
        _ => errorRejoinCooldown,
      },
      _ => switch (mapped.kind) {
        CommunityErrorKind.network => errorNetwork,
        CommunityErrorKind.unauthenticated => errorUnauthenticated((host ?? CommunityHost.current).name),
        CommunityErrorKind.rateLimited => errorRateLimited,
        CommunityErrorKind.contentBlocked => errorContentBlocked,
        CommunityErrorKind.invalidInput => errorInvalidInput,
        CommunityErrorKind.forbidden => errorForbidden,
        CommunityErrorKind.notFound => errorNotFound,
        CommunityErrorKind.unavailable => errorUnavailable,
        CommunityErrorKind.unknown => errorUnknown,
      },
    };
  }

  String _limit(CommunityException error, String key, String Function(int) withValue, String fallback) =>
      switch (errorDetails(error.message)?[key]) {
        final num value when value > 0 => withValue(value.toInt()),
        _ => fallback,
      };

  String _megabytes(num bytes) => '${NumberFormat('#,##0.#', localeName).format(bytes / (1024 * 1024))} MB';

  String ideaLevelsError(String? details) {
    final data = errorDetails(details);
    final price = data?['last_price'];
    if (price is! num) return errorInvalidIdeaLevels;
    final text = NumberFormat.decimalPattern(localeName).format(price);
    return switch (data?['direction']) {
      'bullish' => errorIdeaTargetAbove(text),
      'bearish' => errorIdeaTargetBelow(text),
      _ => errorInvalidIdeaLevels,
    };
  }

  String alertAlreadyMet(String? details) {
    final data = errorDetails(details);
    final code = data?['stock_code'];
    final price = data?['price'];
    final change = data?['change_pct'];
    if (code is String && code.isNotEmpty && price is num) {
      return errorAlertAlreadyMetPrice('\$$code', NumberFormat.decimalPattern(localeName).format(price));
    }
    if (code is String && code.isNotEmpty && change is num) {
      return errorAlertAlreadyMetMove('\$$code', '${NumberFormat('+#,##0.##;-#,##0.##', localeName).format(change)}%');
    }
    return errorAlertAlreadyMet;
  }

  String waitDuration(Duration wait) {
    final hours = (wait.inMinutes / 60).ceil().clamp(1, 1 << 20);
    return hours >= 48 ? pollTimeDays((hours / 24).ceil()) : pollTimeHours(hours);
  }

  String relativeTime(DateTime time, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final diff = current.difference(time);
    if (diff.inSeconds < 60) return justNow;
    if (diff.inMinutes < 60) return minutesAgo(diff.inMinutes);
    if (diff.inHours < 24) return hoursAgo(diff.inHours);
    if (diff.inDays < 7) return daysAgo(diff.inDays);
    final local = time.toLocal();
    final pattern = local.year == current.year ? DateFormat.MMMd(localeName) : DateFormat.yMMMd(localeName);
    return pattern.format(local);
  }

  String clockTime(DateTime time) => DateFormat.Hm(localeName).format(time.toLocal());

  String dayLabel(DateTime time, {DateTime? now}) {
    final local = time.toLocal();
    final current = (now ?? DateTime.now()).toLocal();
    final day = DateTime(local.year, local.month, local.day);
    final days = DateTime(current.year, current.month, current.day).difference(day).inDays;
    if (days == 0) return today;
    if (days == 1) return yesterday;
    final pattern = local.year == current.year ? DateFormat.MMMMEEEEd(localeName) : DateFormat.yMMMMEEEEd(localeName);
    return pattern.format(local);
  }

  String remainingTime(Duration left) {
    if (left.inDays >= 1) return pollTimeDays(left.inDays);
    if (left.inHours >= 1) return pollTimeHours(left.inHours);
    return pollTimeMinutes(left.inMinutes < 1 ? 1 : left.inMinutes);
  }
}

Map<String, Object?>? errorDetails(String? details) {
  final text = details?.trim() ?? '';
  if (!text.startsWith('{')) return null;
  try {
    final value = jsonDecode(text);
    return value is Map<String, Object?> ? value : null;
  } on FormatException {
    return null;
  }
}
