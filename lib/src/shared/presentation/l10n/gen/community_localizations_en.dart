// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'community_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CommunityLocalizationsEn extends CommunityLocalizations {
  CommunityLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get disclaimer => 'This content is a user opinion, not an investment recommendation.';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';

  @override
  String get you => 'You';

  @override
  String get edited => '(edited)';

  @override
  String get justNow => 'just now';

  @override
  String minutesAgo(int count) {
    return '${count}m';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h';
  }

  @override
  String daysAgo(int count) {
    return '${count}d';
  }

  @override
  String get errorNetwork => 'No connection. Check your network.';

  @override
  String errorUnauthenticated(String host) {
    return 'Your session has ended. Please sign in to $host again.';
  }

  @override
  String get errorRateLimited => 'You\'re going too fast. Try again in a moment.';

  @override
  String get errorContentBlocked => 'Your content contains words or phrases that aren\'t allowed.';

  @override
  String get errorInvalidInput => 'Invalid data.';

  @override
  String get errorForbidden => 'You don\'t have access to do this.';

  @override
  String get errorNotFound => 'Content not found or has been deleted.';

  @override
  String get errorUnavailable => 'Service is unavailable. Try again later.';

  @override
  String get errorUnknown => 'Something went wrong. Try again.';

  @override
  String get feedLatest => 'Latest';

  @override
  String get feedFollowing => 'Following';

  @override
  String get feedEmpty => 'No posts yet. Be the first!';

  @override
  String get feedFollowingEmpty => 'No posts from people you follow yet.';

  @override
  String stockFeedEmpty(String code) {
    return 'No discussion about \$$code yet.';
  }

  @override
  String get userFeedEmpty => 'No posts yet.';

  @override
  String newPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count new posts', one: '1 new post');
    return '$_temp0';
  }

  @override
  String get composePrompt => 'What\'s your take on the market today?';

  @override
  String get composeTitle => 'New post';

  @override
  String get composeHint => 'Share your analysis. Use \$CODE to tag stocks or indices and @username to mention people.';

  @override
  String get composeSubmit => 'Post';

  @override
  String composeCharsLeft(int count) {
    return '$count characters left';
  }

  @override
  String get composeAddImage => 'Add image';

  @override
  String get composeAddImageOrPdf => 'Attach image or PDF';

  @override
  String get documentTooLarge => 'PDFs can be at most 10 MB.';

  @override
  String get documentOpenFailed => 'The document could not be opened. Try again.';

  @override
  String get documentFallbackName => 'Document.pdf';

  @override
  String openDocument(String name) {
    return 'Open $name';
  }

  @override
  String get errorAttachmentNotAllowed =>
      'This attachment format is not accepted in this chat. Support chat accepts the formats listed by the server; other chats accept images only.';

  @override
  String get composeRemoveImage => 'Remove image';

  @override
  String get composeTooManyImages => 'Up to 4 images';

  @override
  String get composeImageTooLarge => 'Images must be 5 MB or smaller';

  @override
  String get composePosted => 'Posted';

  @override
  String get sentimentLabel => 'Sentiment';

  @override
  String get sentimentBullish => 'Bullish';

  @override
  String get sentimentBearish => 'Bearish';

  @override
  String get sentimentNeutral => 'Neutral';

  @override
  String get sentimentNone => 'None';

  @override
  String get like => 'Like';

  @override
  String get unlike => 'Unlike';

  @override
  String get comment => 'Comment';

  @override
  String get reply => 'Reply';

  @override
  String get postDetail => 'Post';

  @override
  String get postNotFound => 'Post not found or has been deleted.';

  @override
  String get postDeleted => 'Post deleted';

  @override
  String get deletePostConfirm => 'Delete this post?';

  @override
  String get deleteCommentConfirm => 'Delete this comment?';

  @override
  String get comments => 'Comments';

  @override
  String get noComments => 'No comments yet. Start the discussion!';

  @override
  String get writeComment => 'Write a comment…';

  @override
  String replyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String get commentDeleted => '[comment deleted]';

  @override
  String viewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'View $count more replies',
      one: 'View 1 more reply',
    );
    return '$_temp0';
  }

  @override
  String get loadMoreComments => 'Load more comments';

  @override
  String get continueThread => 'Continue thread';

  @override
  String get commentSortTop => 'Most relevant';

  @override
  String get commentSortLatest => 'Newest';

  @override
  String get commentSortTooltip => 'Sort comments';

  @override
  String get commentsFirst => 'Be the first to comment';

  @override
  String viewMoreComments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'View $count more comments',
      one: 'View 1 more comment',
    );
    return '$_temp0';
  }

  @override
  String get addComment => 'Add a comment…';

  @override
  String get threadContext => 'Continuing thread';

  @override
  String get collapse => 'Collapse';

  @override
  String get expand => 'Expand';

  @override
  String hiddenReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replies hidden',
      one: '1 reply hidden',
    );
    return '$_temp0';
  }

  @override
  String get newCommentsAvailable => 'New comments available';

  @override
  String get report => 'Report';

  @override
  String get reportTitle => 'Report content';

  @override
  String get reportDetailsHint => 'Additional details (optional)';

  @override
  String get reportSent => 'Report sent. Thank you.';

  @override
  String get reasonSpam => 'Spam';

  @override
  String get reasonAbuse => 'Harassment / abuse';

  @override
  String get reasonScam => 'Scam';

  @override
  String get reasonPumpAndDump => 'Pump and dump';

  @override
  String get reasonMisinformation => 'Misleading information';

  @override
  String get reasonOther => 'Other';

  @override
  String get block => 'Block';

  @override
  String get unblock => 'Unblock';

  @override
  String blockConfirm(String name) {
    return 'Block $name? You won\'t see each other\'s posts, comments, or messages.';
  }

  @override
  String blocked(String name) {
    return '$name blocked';
  }

  @override
  String unblockConfirm(String name) {
    return 'Unblock $name? You\'ll be able to see each other\'s posts, comments, and messages again.';
  }

  @override
  String unblocked(String name) {
    return '$name unblocked';
  }

  @override
  String get blockedUsersTitle => 'Blocked accounts';

  @override
  String get blockedUsersHint => 'See and unblock accounts you\'ve blocked.';

  @override
  String get blockedUsersEmpty => 'You haven\'t blocked anyone.';

  @override
  String get blockedUsersManage => 'Manage';

  @override
  String get follow => 'Follow';

  @override
  String get followingLabel => 'Following';

  @override
  String followers(int count) {
    return '$count followers';
  }

  @override
  String followingCount(int count) {
    return '$count following';
  }

  @override
  String postsCount(int count) {
    return '$count posts';
  }

  @override
  String get profileStatPosts => 'Posts';

  @override
  String get profileStatFollowers => 'Followers';

  @override
  String get followsYou => 'Follows you';

  @override
  String get sendMessage => 'Message';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get displayName => 'Display name';

  @override
  String get bio => 'Bio';

  @override
  String get changeAvatar => 'Change photo';

  @override
  String get profileNotFound => 'User not found.';

  @override
  String get watch => 'Watch';

  @override
  String get watching => 'Watching';

  @override
  String watchers(int count) {
    return '$count watchers';
  }

  @override
  String get stockDiscussion => 'Discuss';

  @override
  String get stockNotFound => 'Invalid stock or index code.';

  @override
  String get chats => 'Chats';

  @override
  String get noChats => 'No conversations yet.';

  @override
  String get selectChat => 'Select a conversation to start chatting.';

  @override
  String get newGroup => 'New group';

  @override
  String get groupName => 'Group name';

  @override
  String get addMembers => 'Add members';

  @override
  String get create => 'Create';

  @override
  String get searchUsers => 'Search users…';

  @override
  String members(int count) {
    return '$count members';
  }

  @override
  String get online => 'Online';

  @override
  String typing(String name) {
    return '$name is typing…';
  }

  @override
  String get typingMany => 'Several people are typing…';

  @override
  String get typingSomeone => 'Someone is typing…';

  @override
  String get messageHint => 'Write a message…';

  @override
  String get messageDeleted => '[message deleted]';

  @override
  String get messageFailed => 'Failed to send. Tap to retry.';

  @override
  String get messageRead => 'Read';

  @override
  String get messageSent => 'Sent';

  @override
  String get messageSending => 'Sending…';

  @override
  String get messagePending => 'Waiting to send';

  @override
  String get offlineBanner => 'You\'re offline. Showing saved data.';

  @override
  String get offlineChatBanner => 'You\'re offline. Text messages will be sent automatically once you\'re back online.';

  @override
  String get errorAttachmentOffline => 'Images and documents can only be sent while online.';

  @override
  String get reconnecting => 'Reconnecting…';

  @override
  String get attachment => '[attachment]';

  @override
  String get replyToMessage => 'Reply to message';

  @override
  String get deleteMessageConfirm => 'Delete this message for everyone?';

  @override
  String get leaveRoom => 'Leave';

  @override
  String get mute => 'Mute';

  @override
  String get unmute => 'Unmute';

  @override
  String get sendShortcutHint => 'Enter to send, Shift+Enter for a new line';

  @override
  String get notifications => 'Notifications';

  @override
  String get noNotifications => 'No notifications yet.';

  @override
  String get markAllRead => 'Mark all as read';

  @override
  String notifReply(String name) {
    return '$name replied to you';
  }

  @override
  String notifMention(String name) {
    return '$name mentioned you';
  }

  @override
  String notifLike(String name, int count, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name and $others others liked your content',
      one: '$name liked your content',
    );
    return '$_temp0';
  }

  @override
  String notifFollow(String name) {
    return '$name started following you';
  }

  @override
  String notifMessage(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new messages from $name',
      one: 'New message from $name',
    );
    return '$_temp0';
  }

  @override
  String get someone => 'Someone';

  @override
  String get typingShort => 'typing…';

  @override
  String get messageDelivered => 'Delivered';

  @override
  String get pollAddTooltip => 'Add poll';

  @override
  String get pollRemove => 'Remove poll';

  @override
  String pollOptionHint(int index) {
    return 'Choice $index';
  }

  @override
  String get pollAddOption => 'Add choice';

  @override
  String get pollDuration => 'Duration';

  @override
  String get pollDuration1h => '1 hour';

  @override
  String get pollDuration6h => '6 hours';

  @override
  String get pollDuration1d => '1 day';

  @override
  String get pollDuration3d => '3 days';

  @override
  String get pollDuration7d => '7 days';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votes',
      one: '1 vote',
      zero: 'No votes yet',
    );
    return '$_temp0';
  }

  @override
  String pollEndsIn(String time) {
    return '$time left';
  }

  @override
  String get pollEnded => 'Final results';

  @override
  String get pollYourVote => 'Your vote';

  @override
  String get pollInvalidDraft => 'Fill in 2–4 distinct choices, up to 40 characters each.';

  @override
  String pollTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count minutes', one: '1 minute');
    return '$_temp0';
  }

  @override
  String pollTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count hours', one: '1 hour');
    return '$_temp0';
  }

  @override
  String pollTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count days', one: '1 day');
    return '$_temp0';
  }

  @override
  String get errorPollClosed => 'This poll has ended.';

  @override
  String get errorAlreadyVoted => 'You already voted in this poll.';

  @override
  String get errorOwnPoll => 'You can\'t vote in your own poll.';

  @override
  String get errorInvalidPoll => 'Invalid poll. Check the choices and duration.';

  @override
  String get errorDuplicateContent => 'You\'ve sent the same content several times. Try again in a few minutes.';

  @override
  String get errorUserMuted => 'Your account is temporarily restricted from posting.';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get supportOfficialBadge => 'Official CS';

  @override
  String get supportOfficialChannel => 'Official support';

  @override
  String get supportOpenLink => 'Open guide';

  @override
  String get supportRatePrompt => 'Rate this service';

  @override
  String get supportRated => 'Thanks for your rating';

  @override
  String get errorSecretRequestBlocked =>
      'Message held: support staff may not ask for OTP, PIN, or passwords. A supervisor has been notified.';

  @override
  String get supportTitle => 'Help / Chat with CS';

  @override
  String get supportPickTopic => 'How can we help?';

  @override
  String get supportPickTopicHint => 'Pick a topic so the right agent can help you right away.';

  @override
  String get supportHistory => 'View chat history';

  @override
  String supportOutOfHours(String time) {
    return 'Support is closed right now. We\'ll reply from $time.';
  }

  @override
  String get supportStatusWaiting => 'Waiting for an agent';

  @override
  String supportQueueAhead(int count) {
    return '$count tickets ahead of you';
  }

  @override
  String supportStatusHandled(String name) {
    return 'Handled by $name – Official CS';
  }

  @override
  String get supportStatusWaitingYou => 'Waiting for your reply';

  @override
  String get supportStatusResolved => 'Resolved';

  @override
  String get supportStatusClosed => 'Closed';

  @override
  String get supportMenu => 'Support menu';

  @override
  String get supportEndChat => 'End chat';

  @override
  String get supportEndConfirm => 'End this chat and mark the ticket as done?';

  @override
  String get supportComplaint => 'File a complaint';

  @override
  String get supportComplaintConfirm =>
      'This ticket will be recorded as a formal complaint with a resolution deadline. Continue?';

  @override
  String get supportReportFake => 'Report a fake agent';

  @override
  String get supportReportFakeHint => 'Tell us what happened: who contacted you, how, and what they asked for.';

  @override
  String get supportSend => 'Send';

  @override
  String get supportMyTickets => 'My tickets';

  @override
  String get supportNoTickets => 'No tickets yet.';

  @override
  String get supportNewTicket => 'New ticket';

  @override
  String get supportRateTitle => 'Rate our support';

  @override
  String get supportRateComment => 'Comment (optional)';

  @override
  String get supportRateSubmit => 'Submit rating';

  @override
  String supportSensitiveWarning(String kinds, String host) {
    return 'This message contains $kinds and will be masked. $host support never asks for your OTP, PIN, or password.';
  }

  @override
  String get supportKindOtp => 'an OTP code';

  @override
  String get supportKindPassword => 'a password/PIN';

  @override
  String get supportKindCard => 'a card number';

  @override
  String get supportKindNik => 'an ID number';

  @override
  String get supportKindAccount => 'an account number';

  @override
  String get supportComplaintFiled => 'Complaint recorded. The resolution deadline is shown in the chat.';

  @override
  String get supportFakeReported => 'Report sent. Our team will follow up shortly.';

  @override
  String get supportClosed => 'Chat ended.';

  @override
  String get officialAccountBadge => 'Official';

  @override
  String get pinnedLabel => 'Pinned';

  @override
  String get announcementLabel => 'Announcement';

  @override
  String notifAnnouncement(String name) {
    return '$name posted an announcement';
  }

  @override
  String supportTicketClosedNotice(String ticket) {
    return 'Ticket #$ticket is closed and can no longer be answered.';
  }

  @override
  String supportTicketMeta(String date, String status) {
    return '$date · $status';
  }

  @override
  String supportRating(int rating) {
    return 'Rated $rating/5';
  }

  @override
  String get supportUnavailable => 'Support chat is unavailable. Please try again shortly.';

  @override
  String get errorUnsupportedType =>
      'This file type is not supported. Images: JPEG, PNG, WebP, or GIF (no GIF for profile photos). Support chat also accepts documents and videos listed by the server.';

  @override
  String get errorFileTooLarge =>
      'The file is too large. Limits: 5 MB for images and 2 MB for profile photos; document and video limits in support chat are set by the server.';

  @override
  String get errorEmptyFile => 'The file is empty. Choose another file.';

  @override
  String get errorInvalidImage => 'The image is damaged or cannot be read. Try another image.';

  @override
  String get errorImageTooLarge =>
      'The image resolution is too high. The maximum is 10,000 pixels per side and 40 megapixels.';

  @override
  String get errorInvalidPdf => 'The PDF is damaged or cannot be read.';

  @override
  String get errorPdfEncrypted => 'Password-protected PDFs cannot be sent. Remove the password and send it again.';

  @override
  String get errorPdfActiveContent =>
      'The PDF contains scripts, embedded files, or other active content. Save it again as a plain PDF (for example with Print to PDF) and send it again.';

  @override
  String get errorUploadForbidden => 'You are not allowed to upload files here.';

  @override
  String get errorTooManyUploads => 'You have reached the upload limit for today. Please try again tomorrow.';

  @override
  String get errorUploadBusy => 'The upload server is busy. Please try again shortly.';

  @override
  String get errorStorageUnavailable => 'File uploads are unavailable right now. Please try again later.';

  @override
  String get errorConsentRequired => 'Accept the latest Terms and Community Guidelines to post content.';

  @override
  String get consentDeclined => 'Not sent. Accept the latest documents to post; your draft has been kept.';

  @override
  String get consentTitle => 'Your agreement is needed';

  @override
  String get consentIntro => 'Before joining the discussion, please read and accept the following documents.';

  @override
  String consentAgree(String documents) {
    return 'I have read and agree to $documents.';
  }

  @override
  String get consentAccept => 'Agree';

  @override
  String get consentLater => 'Later';

  @override
  String get consentRead => 'Read';

  @override
  String get consentReview => 'Review';

  @override
  String get consentAccepted => 'Thank you. Your agreement has been saved.';

  @override
  String consentBannerUpdated(String documents) {
    return '$documents updated — review and accept.';
  }

  @override
  String consentBannerRequired(String documents) {
    return 'Review and accept $documents to join the discussion.';
  }

  @override
  String legalVersion(int version, String date) {
    return 'Version $version · effective $date';
  }

  @override
  String get legalChanges => 'What changed';

  @override
  String get listAnd => 'and';

  @override
  String get accountSettingsTitle => 'Privacy & account';

  @override
  String get accountLegalSection => 'Legal documents';

  @override
  String get accountDataSection => 'Your data';

  @override
  String get accountExport => 'Download my data';

  @override
  String get accountExportHint => 'A copy of your community data in JSON format. Available 3 times a day.';

  @override
  String get accountExportSaved => 'Your community data has been downloaded.';

  @override
  String get accountExportLimit => 'Data downloads are limited to 3 per day. Please try again tomorrow.';

  @override
  String get accountExportPending =>
      'Your data is being prepared. We will notify you when it is ready, then tap Download my data again.';

  @override
  String get accountDelete => 'Delete community account';

  @override
  String get accountDeleteHint => 'Removes your community profile and content. Your trading account is not affected.';

  @override
  String get accountDeleteTitle => 'Delete your community account?';

  @override
  String get accountDeleteIntro => 'What happens when you delete your community account:';

  @override
  String get accountDeleteContent => 'Your posts, comments, and chat messages are removed for everyone.';

  @override
  String get accountDeleteArchive => 'A copy of the content is archived for the regulator as required by law.';

  @override
  String get accountDeleteRelations => 'Your followers, the accounts you follow, blocks, and mutes are removed.';

  @override
  String get accountDeleteSupport =>
      'Customer service tickets stay on record for compliance, but support chat messages and attachments are deleted too.';

  @override
  String accountDeleteTrading(String host) {
    return 'Your $host trading account is not affected.';
  }

  @override
  String get accountDeleteFresh => 'When you open the community again, a new empty community profile is created.';

  @override
  String accountDeleteRejoin(String time) {
    return 'After deletion, you can open the community again only after $time.';
  }

  @override
  String get errorUserBanned => 'Your account is blocked from community features.';

  @override
  String errorRejoinCooldownIn(String time) {
    return 'Your community account was recently deleted. You can join again in $time.';
  }

  @override
  String get errorRejoinCooldown => 'Your community account was recently deleted. Please try again later.';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get accountDeleteWord => 'DELETE';

  @override
  String get accountDeleteConfirm => 'Delete account';

  @override
  String get accountDeleteProgress => 'Deleting your community account…';

  @override
  String get accountDeleted => 'Your community account has been deleted.';

  @override
  String get deletedAccount => 'Deleted account';

  @override
  String get deletedAccountSubtitle => 'This account has been deleted';

  @override
  String get deletedAccountNotice => 'This person deleted their account. You can still read your chat history.';

  @override
  String get errorNewAccountImage => 'New accounts cannot attach images yet. Please try again in a few days.';

  @override
  String get errorNewAccountLink => 'New accounts cannot share links yet. Please try again in a few days.';

  @override
  String get errorLinkBlocked => 'This link is not allowed.';

  @override
  String get errorContactBlocked => 'This content cannot be sent because it breaks the Community Guidelines.';

  @override
  String errorSlowMode(int seconds) {
    return 'Slow mode is on. Wait $seconds seconds before sending again.';
  }

  @override
  String get errorSlowModeShort => 'Slow mode is on. Wait a moment before sending again.';

  @override
  String get errorDmNotAllowed => 'This user does not accept direct messages from you.';

  @override
  String get errorDmRequestLimit =>
      'Wait until the recipient accepts your message request before sending more messages.';

  @override
  String get errorOfficialNoDm => 'Official accounts do not accept direct messages. Contact support for help.';

  @override
  String get officialDmNotice => 'Official accounts do not receive messages. Contact support for help.';

  @override
  String get officialContact => 'Contact support';

  @override
  String get errorSocialDisabled =>
      'Community features are temporarily unavailable. Customer support chat still works.';

  @override
  String get errorEditWindowExpired => 'The edit window has passed.';

  @override
  String get errorPollNotEditable => 'Posts with a poll cannot be edited.';

  @override
  String get errorImageBlocked => 'This image cannot be uploaded because it breaks the Community Guidelines.';

  @override
  String get errorImageCheckUnavailable => 'Image checks are unavailable right now. Please try again shortly.';

  @override
  String get errorAppealExists => 'An appeal for this has already been filed.';

  @override
  String get errorAppealWindowClosed => 'The appeal window has closed.';

  @override
  String get errorAppealNotAllowed => 'This decision cannot be appealed.';

  @override
  String get errorAppealReason => 'The appeal reason must be 10–1000 characters.';

  @override
  String get errorQueryTooShort => 'The search term is too short.';

  @override
  String get errorQueryTooLong => 'The search term is too long.';

  @override
  String get errorShareNotAllowed => 'The post cannot be shared to this chat.';

  @override
  String get errorTooManyTargets => 'Too many recipients for one send.';

  @override
  String get errorDuplicateTarget => 'This recipient is already on the list.';

  @override
  String get errorBlockedTarget => 'You can\'t send to this account.';

  @override
  String get errorNotMember => 'You\'re not a member of this chat.';

  @override
  String get errorUserNotFound => 'User not found.';

  @override
  String get errorInvalidTarget => 'That recipient isn\'t valid.';

  @override
  String get shareReasonDmNotAllowed => 'Not accepting messages';

  @override
  String get shareReasonCannotSend => 'Can\'t be messaged';

  @override
  String get shareReasonAdminsOnly => 'Only admins can post';

  @override
  String get shareReasonRoomDisabled => 'Room is closed';

  @override
  String get shareReasonMessageRequest => 'Sent as a message request';

  @override
  String get errorRequestNotFound => 'The message request no longer exists.';

  @override
  String get errorInvalidQuietHours => 'The quiet hours are not valid.';

  @override
  String get socialUnavailableTitle => 'Community is unavailable';

  @override
  String get socialUnavailableBody => 'Community features are under maintenance. Customer support chat still works.';

  @override
  String get featureUnavailable => 'This feature is not available right now.';

  @override
  String get updateRequiredTitle => 'Update the app';

  @override
  String get updateRequiredBody =>
      'This app version is no longer supported by community features. Update the app to continue.';

  @override
  String get moderationHeld => 'Pending review';

  @override
  String get moderationHeldHint => 'Only you can see it until a moderator reviews it.';

  @override
  String get moderationHidden => 'Hidden by a moderator';

  @override
  String get moderationHiddenHint => 'Other people cannot see this content.';

  @override
  String get messageRequests => 'Message requests';

  @override
  String get messageRequestsEmpty => 'No message requests.';

  @override
  String messageRequestMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count messages', one: '1 message');
    return '$_temp0';
  }

  @override
  String messageRequestIntro(String name) {
    return 'You don\'t follow $name. Accept to reply, or decline to hide this request.';
  }

  @override
  String get messageRequestAccept => 'Accept';

  @override
  String get messageRequestDecline => 'Decline';

  @override
  String get messageRequestBlock => 'Block & report';

  @override
  String messageRequestBlockConfirm(String name) {
    return 'Block $name and report this request as spam?';
  }

  @override
  String get messageRequestAccepted => 'Request accepted.';

  @override
  String get messageRequestDeclined => 'Request declined.';

  @override
  String get messageRequestImageHidden => 'Images stay blurred until you accept the request.';

  @override
  String dmRequestSenderNotice(String name, int max) {
    return 'If $name doesn\'t follow you, your messages arrive as a message request. You can send up to $max messages until it is accepted.';
  }

  @override
  String dmRequestLimitNotice(String name, int max) {
    return 'You have sent $max messages. Wait for $name to accept your message request.';
  }

  @override
  String get accountMessagesSection => 'Direct messages';

  @override
  String get dmPolicyTitle => 'Who can send you direct messages';

  @override
  String get dmPolicyEveryone => 'Everyone';

  @override
  String get dmPolicyEveryoneHint => 'People you don\'t follow arrive in Message requests.';

  @override
  String get dmPolicyFollowing => 'Only people I follow';

  @override
  String get dmPolicyNone => 'No one';

  @override
  String get dmPolicyNoneHint => 'Existing conversations keep working.';

  @override
  String get dmPolicySaved => 'Message settings saved.';

  @override
  String get mentionPolicySection => 'Mentions';

  @override
  String get mentionPolicyTitle => 'Who can mention you';

  @override
  String get mentionPolicyHint =>
      'Others can still type your @name, but if they aren\'t allowed you won\'t be notified and your name won\'t appear in suggestions.';

  @override
  String get mentionPolicyEveryone => 'Everyone';

  @override
  String get mentionPolicyFollowing => 'Only people I follow';

  @override
  String get mentionPolicyNone => 'No one';

  @override
  String get mentionPolicySaved => 'Mention settings saved.';

  @override
  String get appealAction => 'Appeal';

  @override
  String get appealTitle => 'File an appeal';

  @override
  String get appealHint => 'Explain why you think this decision is wrong (10–1000 characters).';

  @override
  String get appealSubmit => 'Send appeal';

  @override
  String get appealSent => 'Appeal sent. We\'ll let you know the outcome.';

  @override
  String get myAppeals => 'My appeals';

  @override
  String get myAppealsEmpty => 'No appeals yet.';

  @override
  String get appealStatusPending => 'Under review';

  @override
  String get appealStatusAccepted => 'Accepted';

  @override
  String get appealStatusRejected => 'Rejected';

  @override
  String get appealTargetSanction => 'Account sanction';

  @override
  String get appealTargetPost => 'Post';

  @override
  String get appealTargetComment => 'Comment';

  @override
  String get appealTargetMessage => 'Message';

  @override
  String appealDecisionNote(String note) {
    return 'Note: $note';
  }

  @override
  String get activeSanctions => 'Active sanctions';

  @override
  String get noActiveSanctions => 'No active sanctions.';

  @override
  String get sanctionWarning => 'Warning';

  @override
  String get sanctionMute => 'Posting restricted';

  @override
  String get sanctionBan => 'Account banned';

  @override
  String sanctionUntil(String date) {
    return 'Until $date';
  }

  @override
  String get sanctionPermanent => 'No end date';

  @override
  String get accountAppealsSection => 'Appeals & sanctions';

  @override
  String get accountAppealsHint => 'See active sanctions and your appeal status.';

  @override
  String get notifAppealAccepted => 'Your appeal was accepted';

  @override
  String get notifAppealRejected => 'Your appeal was rejected';

  @override
  String get notificationSettings => 'Notifications';

  @override
  String get notificationSettingsHint => 'Choose in-app and push notifications per type, plus quiet hours.';

  @override
  String get notifTypeReply => 'Replies';

  @override
  String get notifTypeMention => 'Mentions';

  @override
  String get notifTypeLike => 'Likes';

  @override
  String get notifTypeFollow => 'New followers';

  @override
  String get notifTypeMessage => 'Chat messages';

  @override
  String get notifTypeAnnouncement => 'Announcements';

  @override
  String get notifTypeAppeal => 'Appeals';

  @override
  String get notifTypeTrade => 'Trades';

  @override
  String get notifTypeTradeHint => 'Orders and stock trades';

  @override
  String get notifTypeFunds => 'Funds';

  @override
  String get notifTypeFundsHint => 'Deposits, withdrawals, and RDN';

  @override
  String get notifTypeMarket => 'Market';

  @override
  String get notifTypeMarketHint => 'Price alerts, IPOs, and corporate actions';

  @override
  String get notifTypeHostInfo => 'Info';

  @override
  String notifTypeHostInfoHint(String host) {
    return 'Other information from $host';
  }

  @override
  String get notifTypePromo => 'Promotions';

  @override
  String get notifTypePromoHint => 'Promotions and offers';

  @override
  String notifSectionHost(String host) {
    return '$host notifications';
  }

  @override
  String get notifGroupNew => 'New';

  @override
  String get notifGroupEarlier => 'Earlier';

  @override
  String notifHostImportantHint(String host) {
    return 'Important messages from $host are always delivered, even during quiet hours.';
  }

  @override
  String get notifInApp => 'In app';

  @override
  String get notifPush => 'Push';

  @override
  String get notifSupportAlwaysOn => 'Messages from official support are always delivered.';

  @override
  String get quietHours => 'Quiet hours';

  @override
  String get quietHoursHint => 'Push is delayed during quiet hours (WIB). In-app notifications still arrive.';

  @override
  String get quietHoursStart => 'Start';

  @override
  String get quietHoursEnd => 'End';

  @override
  String quietHoursRange(String start, String end) {
    return '$start–$end WIB';
  }

  @override
  String notifFollowMany(String name, int others) {
    return '$name and $others others started following you';
  }

  @override
  String get searchTitle => 'Search';

  @override
  String get searchHint => 'Search posts, users, \$CODE, #hashtag';

  @override
  String get searchTabAll => 'All';

  @override
  String get searchTabPosts => 'Posts';

  @override
  String get searchTabUsers => 'Users';

  @override
  String get searchTabStocks => 'Stocks & Indices';

  @override
  String get searchTabHashtags => 'Hashtags';

  @override
  String searchMinLength(int min) {
    return 'Type at least $min characters.';
  }

  @override
  String searchNoResults(String query) {
    return 'No results for \"$query\".';
  }

  @override
  String get searchSeeAll => 'See all';

  @override
  String postsLast7Days(int count) {
    return '$count posts (7 days)';
  }

  @override
  String get trendingHashtags => 'Trending hashtags';

  @override
  String hashtagFeedEmpty(String tag) {
    return 'No posts with #$tag yet.';
  }

  @override
  String get trendingTitle => 'Trending';

  @override
  String get trendingStocks => 'Stocks & Indices';

  @override
  String get trendingRising => 'Rising';

  @override
  String get trendingPosts => 'Popular';

  @override
  String get trendingWindowDay => '24 hours';

  @override
  String get trendingWindowWeek => '7 days';

  @override
  String get trendingEmpty => 'No trending data yet.';

  @override
  String trendingPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count posts', one: '1 post');
    return '$_temp0';
  }

  @override
  String trendingGrowth(String percent) {
    return '+$percent%';
  }

  @override
  String get sentimentTitle => 'Community sentiment';

  @override
  String get sentimentNoData => 'No posts with a sentiment label yet.';

  @override
  String sentimentBasedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'From $count posts', one: 'From 1 post');
    return '$_temp0';
  }

  @override
  String get editAction => 'Edit';

  @override
  String get editPostTitle => 'Edit post';

  @override
  String get editCommentTitle => 'Edit comment';

  @override
  String get editSaved => 'Changes saved.';

  @override
  String get bookmarkAdd => 'Save';

  @override
  String get bookmarkRemove => 'Remove from saved';

  @override
  String get bookmarksTitle => 'Saved';

  @override
  String get bookmarksEmpty => 'No saved posts yet.';

  @override
  String get bookmarkAdded => 'Post saved.';

  @override
  String get bookmarkRemoved => 'Removed from saved.';

  @override
  String get reactionAdd => 'React';

  @override
  String get shareToChat => 'Send to chat';

  @override
  String get sharePickRoom => 'Send to…';

  @override
  String get shareMessageHint => 'Add a message (optional)';

  @override
  String get shareSent => 'Post sent to the chat.';

  @override
  String get shareNoRooms => 'No chats yet. Start a conversation first.';

  @override
  String get postLinkCopy => 'Copy link';

  @override
  String get postLinkShare => 'Share to other apps';

  @override
  String get postLinkCopied => 'Link copied.';

  @override
  String get postLinkUnavailable => 'The post from this link is not available.';

  @override
  String get profileLinkCopy => 'Copy profile link';

  @override
  String get profileLinkShare => 'Share profile';

  @override
  String get profileLinkUnavailable => 'The profile from this link is not available.';

  @override
  String get ideaAdd => 'Idea';

  @override
  String get ideaEditorTitle => 'Idea tracker';

  @override
  String get ideaStockLabel => 'Stock code';

  @override
  String get ideaStockHint => 'Search a stock code, e.g. BBCA';

  @override
  String get ideaMentionedLabel => 'From your post';

  @override
  String ideaStockMismatch(String codes, String code) {
    return 'Your post mentions $codes, not \$$code. Pick the same stock or mention \$$code in the post.';
  }

  @override
  String get errorIdeaStockMismatch => 'The idea stock must match the stock mentioned in the post.';

  @override
  String get ideaDirectionLabel => 'Direction';

  @override
  String get ideaHorizonLabel => 'Horizon';

  @override
  String ideaHorizonDays(int days) {
    return '$days trading days';
  }

  @override
  String get ideaTargetLabel => 'Target (optional)';

  @override
  String get ideaStopLabel => 'Stop level (optional)';

  @override
  String ideaTickHint(int tick) {
    return 'Multiple of $tick';
  }

  @override
  String get ideaRemove => 'Remove idea';

  @override
  String get ideaProblemStock => 'Enter a valid stock code.';

  @override
  String ideaProblemPrice(int tick) {
    return 'Price must be a multiple of $tick (IDX tick size).';
  }

  @override
  String get ideaProblemLevels => 'The stop level must be on the opposite side of the target.';

  @override
  String get ideaInvalidDraft => 'Complete the idea first.';

  @override
  String get ideaComposeNote =>
      'Pick the idea\'s direction with Sentiment below. Ideas are scored from daily closing prices and can\'t be edited after posting.';

  @override
  String ideaOpenCount(int open, int max) {
    return '$open of $max active ideas';
  }

  @override
  String get ideaDisclaimer => 'A user\'s note, not investment advice';

  @override
  String get ideaStatusPending => 'Awaiting reference price';

  @override
  String get ideaStatusOpen => 'Running';

  @override
  String get ideaStatusTargetHit => 'Target reached';

  @override
  String get ideaStatusStopHit => 'Stop level touched';

  @override
  String get ideaStatusExpired => 'Horizon ended';

  @override
  String get ideaStatusClosed => 'Closed by author';

  @override
  String get ideaStatusVoid => 'Not scored';

  @override
  String ideaVoidReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'post_removed': 'The post is no longer available.',
      'suspended': 'The stock wasn\'t traded long enough during the horizon.',
      'price_gap': 'A corporate action or a price jump beyond the exchange auto-rejection limit.',
      'no_data': 'No price data for this stock.',
      'target_at_entry': 'The target was already passed at the reference price.',
      'stop_at_entry': 'The stop level was already passed at the reference price.',
      'moderator': 'Cancelled by a moderator.',
      'author_closed': 'Closed by the author before the reference price was set.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get ideaTarget => 'Target';

  @override
  String get ideaStop => 'Stop';

  @override
  String ideaDaysProgress(int used, int total) {
    return 'Day $used of $total';
  }

  @override
  String get ideaEntry => 'Reference price';

  @override
  String get ideaLastClose => 'Last close';

  @override
  String get ideaResult => 'Result price';

  @override
  String get ideaChange => 'Change from reference';

  @override
  String get ideaCloseRequested => 'Closes at the next trading day\'s closing price.';

  @override
  String get ideaFollow => 'Follow idea';

  @override
  String get ideaFollowing => 'Following idea';

  @override
  String get ideaClose => 'Close idea';

  @override
  String get ideaCloseBody =>
      'A running idea closes at the next trading day\'s closing price. An idea without a reference price yet is not scored.';

  @override
  String get notifTypeIdea => 'Ideas';

  @override
  String notifIdeasFinished(int count) {
    return '$count ideas finished';
  }

  @override
  String get errorIdeasDisabled => 'Ideas are not enabled yet.';

  @override
  String get errorInvalidIdea => 'The idea isn\'t valid. Please check it again.';

  @override
  String get errorInvalidIdeaPrice => 'Target and stop must be whole numbers on the IDX tick size.';

  @override
  String get errorInvalidIdeaLevels =>
      'The target must be in the idea\'s direction from the last price, with the stop on the other side.';

  @override
  String get errorIdeaIndexNotAllowed => 'The idea tracker is for stocks only, not indices.';

  @override
  String get errorIdeaStockNotMentioned => 'Mention the idea\'s stock code in the post.';

  @override
  String get errorIdeaNewAccount => 'New accounts can\'t create ideas yet.';

  @override
  String get errorIdeaStockExcluded => 'This stock can\'t be used for an idea.';

  @override
  String get errorIdeaSpecialBoard => 'Stocks on the Special Monitoring Board can\'t be used for ideas.';

  @override
  String get errorIdeaUnknownStock => 'There\'s no price data for this stock yet.';

  @override
  String get errorIdeaLimit => 'You\'ve reached your limit of active ideas.';

  @override
  String get errorIdeaNotFound => 'Idea not found.';

  @override
  String get errorIdeaOwn => 'You can\'t follow your own idea.';

  @override
  String get errorIdeaFinished => 'This idea has already finished.';

  @override
  String get errorIdeaFollowLimit => 'You\'ve reached the limit of ideas you can follow.';

  @override
  String get sharedPostUnavailable => 'Post unavailable';

  @override
  String get imageUnavailable => 'Image unavailable';

  @override
  String get sharedPostLabel => 'Post';

  @override
  String get linkOpenTitle => 'Open link?';

  @override
  String linkOpenBody(String domain) {
    return 'You are about to open $domain outside the app. Make sure you trust this site.';
  }

  @override
  String get linkOpenAction => 'Open';

  @override
  String get linkOpenFailed => 'The link could not be opened.';

  @override
  String get botLabel => 'Bot';

  @override
  String slowModeBanner(int seconds) {
    return 'Slow mode: 1 message every $seconds seconds';
  }

  @override
  String slowModeWait(int seconds) {
    return 'Wait ${seconds}s';
  }

  @override
  String get pinnedMessageLabel => 'Pinned message';

  @override
  String dmRequestPendingSender(String name, int sent, int max) {
    return 'Your messages are still a request ($sent/$max). $name needs to accept it before you can send more.';
  }

  @override
  String dmRequestPendingRecipient(String name) {
    return '$name sent you a message request. Accept it to reply.';
  }

  @override
  String get moderatedContent => 'Moderated content';

  @override
  String get moderatedContentEmpty => 'None of your content was moderated in the last 90 days.';

  @override
  String get moderationRemoved => 'Removed by a moderator';

  @override
  String get stockCardSend => 'Send stock/index card';

  @override
  String get stockCardHint => 'Stock or index code, e.g. BBCA, LQ45, SRI-KEHATI';

  @override
  String get stockCardAdd => 'Add';

  @override
  String get stockCardInvalid => 'Invalid stock or index code';

  @override
  String stockCardLimit(int count) {
    return 'Up to $count codes per message';
  }

  @override
  String get bannerOpen => 'Learn more';

  @override
  String get readMore => 'Read more';

  @override
  String get bannerDismiss => 'Dismiss';

  @override
  String get promoPopupCta => 'View';

  @override
  String get promoPopupLater => 'Later';

  @override
  String get promoPopupClose => 'Close promotion';

  @override
  String get promoPopupLabel => 'Promotion';

  @override
  String get draftsTitle => 'Post drafts';

  @override
  String get draftsEmpty => 'No drafts yet.';

  @override
  String get draftNoText => '(no text)';

  @override
  String get draftSaved => 'Draft saved';

  @override
  String get draftSavedLocally => 'Draft saved on this device';

  @override
  String get draftReplaced => 'This draft was updated on another device; the newer version was loaded.';

  @override
  String draftLimit(int count) {
    return 'You reached the limit of $count drafts. This draft is only saved on this device.';
  }

  @override
  String notifMentionRoom(String name, String room) {
    return '$name mentioned you in $room';
  }

  @override
  String notifFollowedPost(String name) {
    return '$name published a new post';
  }

  @override
  String notifFollowedPostMany(String name, int count) {
    return '$name published $count new posts';
  }

  @override
  String get notifWatchlistDigest => 'Watchlist digest';

  @override
  String notifWatchlistDigestBody(int count, String stocks, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: ', and $others more codes',
      one: ', and 1 more code',
      zero: '',
    );
    return '$count new posts about $stocks$_temp0';
  }

  @override
  String get notifTargetPost => 'post';

  @override
  String get notifTargetComment => 'comment';

  @override
  String get notifTargetMessage => 'message';

  @override
  String notifModerationHidden(String target) {
    return 'Your $target was hidden by a moderator';
  }

  @override
  String notifModerationRemoved(String target) {
    return 'Your $target was removed by a moderator';
  }

  @override
  String get notifModerationAppealable => 'Tap to see details and appeal';

  @override
  String get notifModerationAppealed => 'An appeal for this content was already filed';

  @override
  String notifRoomMuted(String room) {
    return 'A moderator muted you in $room';
  }

  @override
  String notifRoomUnmuted(String room) {
    return 'Your mute in $room was lifted';
  }

  @override
  String notifRoomMutedUntil(String time) {
    return 'You can send messages again after $time';
  }

  @override
  String get notifRoomUnmutedBody => 'You can send messages in this room again';

  @override
  String get notifTypeFollowedPost => 'Posts from accounts you follow';

  @override
  String get notifTypeFollowedPostHint => 'Push is off by default';

  @override
  String get notifTypeWatchlistDigest => 'Watchlist digest';

  @override
  String get notifTypeWatchlistDigestHint => 'Daily at 17:05 WIB';

  @override
  String get notifTypeModeration => 'Moderation';

  @override
  String get notifTypeModerationHint => 'Always shown in the app';

  @override
  String get roomModeratorBadge => 'Moderator';

  @override
  String get roomModeratorNotice => 'You moderate this room. Long-press a member\'s message for moderation actions.';

  @override
  String get roomModHide => 'Hide message';

  @override
  String get roomModMute => 'Mute member';

  @override
  String get roomModEscalate => 'Escalate to staff';

  @override
  String get roomModHideTitle => 'Hide this message?';

  @override
  String get roomModHideBody =>
      'The message is hidden from other members. Staff review every moderator action and the sender can appeal.';

  @override
  String roomModMuteTitle(String name) {
    return 'Mute $name in this room';
  }

  @override
  String get roomModMuteBody => 'The member can still read the room but cannot send messages until the mute ends.';

  @override
  String get roomModEscalateTitle => 'Escalate message to staff';

  @override
  String get roomModEscalateBody => 'The message goes to the staff report queue. It stays visible until staff decide.';

  @override
  String get roomModReason => 'Reason';

  @override
  String get roomModDuration => 'Mute duration';

  @override
  String get roomModNoteHint => 'Note for staff (optional)';

  @override
  String roomModMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String roomModHours(int hours) {
    return '$hours h';
  }

  @override
  String get roomModHidden => 'Message hidden';

  @override
  String roomModMuted(String name, String time) {
    return '$name muted until $time';
  }

  @override
  String get roomModEscalated => 'Message escalated to staff';

  @override
  String roomModMemberMuted(String time) {
    return 'Muted until $time';
  }

  @override
  String roomMutedBanner(String time) {
    return 'A moderator muted you in this room until $time. You can still read messages.';
  }

  @override
  String get roomMutedComposer => 'You are muted in this room';

  @override
  String get errorRoomMuted => 'A moderator muted you in this room.';

  @override
  String get errorNotRoomModerator => 'You no longer moderate this room.';

  @override
  String get errorRoomModeratorSuspended => 'Your moderator rights are suspended.';

  @override
  String get errorRoomModTarget => 'Official accounts, other moderators, and your own messages cannot be moderated.';

  @override
  String get errorAlreadyModerated => 'This action was already taken.';

  @override
  String get photo => 'Photo';

  @override
  String get replyOriginalMissing => 'The original message could not be found.';

  @override
  String get pasteImageFailed => 'The image from the clipboard could not be sent.';

  @override
  String get messageInfo => 'Message info';

  @override
  String get messageInfoRead => 'Read';

  @override
  String get messageInfoDelivered => 'Delivered';

  @override
  String get messageInfoReadBy => 'Read by';

  @override
  String get messageInfoDeliveredTo => 'Delivered to';

  @override
  String get messageInfoNotYet => 'Not yet';

  @override
  String get messageInfoTimeUnknown => 'Time not recorded';

  @override
  String messageInfoPending(int count) {
    return '$count members haven\'t received it';
  }

  @override
  String messageInfoTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String get messageInfoFailed => 'Message info couldn\'t be loaded.';

  @override
  String get copyMessage => 'Copy';

  @override
  String get messageCopied => 'Message copied';

  @override
  String get moreActions => 'More';

  @override
  String get attachmentsTooMany => 'Up to 4 attachments per message.';

  @override
  String get removeAttachment => 'Remove attachment';

  @override
  String get imageTooLarge => 'The image is too large to send.';

  @override
  String get imageDownload => 'Download';

  @override
  String get imageSaved => 'Image saved';

  @override
  String get imageSaveFailed => 'The image couldn\'t be downloaded.';

  @override
  String get imageOpen => 'View image';

  @override
  String get imagePrevious => 'Previous image';

  @override
  String get imageNext => 'Next image';

  @override
  String imageCounter(int index, int count) {
    return '$index of $count';
  }

  @override
  String get imageZoomIn => 'Zoom in';

  @override
  String get imageZoomOut => 'Zoom out';

  @override
  String get imageRotate => 'Rotate';

  @override
  String get imageActualSize => 'Fit to screen';

  @override
  String get imageCopy => 'Copy image';

  @override
  String get imageCopied => 'Image copied';

  @override
  String get imageCopyFailed => 'The image couldn\'t be copied.';

  @override
  String get imageReact => 'React';

  @override
  String get jumpToLatest => 'Jump to latest';

  @override
  String jumpToLatestUnread(int count) {
    return '$count new messages, jump to latest';
  }

  @override
  String get contactCall => 'Call';

  @override
  String get contactSendEmail => 'Send email';

  @override
  String get contactCopy => 'Copy';

  @override
  String get contactPhoneCopied => 'Number copied';

  @override
  String get contactEmailCopied => 'Email copied';

  @override
  String get helpTitle => 'Help Center';

  @override
  String get helpSearchHint => 'Search questions, e.g. forgot PIN';

  @override
  String get helpSearchClear => 'Clear search';

  @override
  String helpCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count articles', one: '1 article');
    return '$_temp0';
  }

  @override
  String get helpEmpty => 'No help articles yet.';

  @override
  String helpSearchEmpty(String query) {
    return 'No articles match “$query”.';
  }

  @override
  String get helpSearchSaved => 'Results from the saved Help Center.';

  @override
  String get helpOffline => 'You\'re offline. Showing the saved Help Center.';

  @override
  String helpUpdated(String date) {
    return 'Updated $date';
  }

  @override
  String get helpWasHelpful => 'Was this helpful?';

  @override
  String get helpYes => 'Yes';

  @override
  String get helpNo => 'No';

  @override
  String get helpFeedbackThanks => 'Thanks for your feedback.';

  @override
  String get helpFeedbackComment => 'Tell us more (optional)';

  @override
  String get helpFeedbackSend => 'Send';

  @override
  String get helpFeedbackCommentSent => 'Your comment has been sent.';

  @override
  String get helpStillNeedHelp => 'Still need help?';

  @override
  String get helpChatCs => 'Chat with CS';

  @override
  String get helpAttachments => 'Attachments';

  @override
  String get helpAttachmentImage => 'Image';

  @override
  String helpAttachmentOpen(String name) {
    return 'Open attachment $name';
  }

  @override
  String get helpAttachmentOpenFailed => 'The attachment could not be opened. Try again.';

  @override
  String get helpSuggestionsTitle => 'This might help';

  @override
  String helpSuggestionsHint(String topic) {
    return 'Articles for $topic. If they don\'t answer your question, continue to CS chat.';
  }

  @override
  String get helpContinueChat => 'Continue to CS chat';

  @override
  String get helpPickAnotherTopic => 'Choose another topic';

  @override
  String get errorHelpArticleNotFound => 'This article is no longer available.';

  @override
  String get errorHelpQuery => 'Search must be 2–100 characters.';

  @override
  String get documentTypePdf => 'PDF';

  @override
  String get documentTypeWord => 'Word';

  @override
  String get documentTypeExcel => 'Excel';

  @override
  String get documentTypePowerPoint => 'PowerPoint';

  @override
  String get documentTypeCsv => 'CSV';

  @override
  String get documentTypeText => 'Text';

  @override
  String get documentTypeOther => 'Document';

  @override
  String get video => 'Video';

  @override
  String videoPlay(String duration) {
    return 'Play video $duration';
  }

  @override
  String get videoOpenExternal => 'Open in video player';

  @override
  String get videoPlayFailed => 'The video cannot be played here. Try again or open it in the device\'s video player.';

  @override
  String get videoOpenFailed => 'The video could not be opened. Try again.';

  @override
  String get videoDownload => 'Download video';

  @override
  String get videoSaved => 'Video saved.';

  @override
  String get videoDownloadFailed => 'The video could not be downloaded. Please try again.';

  @override
  String get videoPause => 'Pause';

  @override
  String get videoResume => 'Play';

  @override
  String get attachmentChecking => 'Checking file…';

  @override
  String get composeAttachFiles => 'Attach photo, video, or document';

  @override
  String get attachmentGroupImages => 'Photos';

  @override
  String get attachmentGroupVideos => 'Videos';

  @override
  String get attachmentGroupDocuments => 'Documents';

  @override
  String attachmentFormatRejected(String name, String formats) {
    return '$name cannot be sent. Accepted formats: $formats.';
  }

  @override
  String attachmentFileTooLarge(String name, String limit) {
    return '$name is too large. The limit is $limit.';
  }

  @override
  String get heicUnsupported =>
      'HEIC photos cannot be converted to JPEG on this device. Save the photo as JPEG, then send it again.';

  @override
  String get errorAttachmentTooLarge => 'The attachment is larger than this chat allows.';

  @override
  String get errorAttachmentTooLong => 'The video is longer than allowed. Send a shorter video.';

  @override
  String get errorKindDisabled => 'This attachment type is not accepted in support chat right now.';

  @override
  String get errorPolicyUnavailable => 'The list of attachment formats could not be loaded. Try again shortly.';

  @override
  String get errorOfficeMacro =>
      'The document contains macros and was rejected for safety. Save it again as .docx, .xlsx, or .pptx without macros.';

  @override
  String get errorOfficeUnsafe => 'The document contains an unsafe embedded object and was rejected.';

  @override
  String get errorArchiveBomb =>
      'The document\'s contents are abnormal (too many or too large when unpacked) and were rejected.';

  @override
  String get errorInvalidText => 'Text and CSV files must use UTF-8 and must not contain binary data.';

  @override
  String get errorInvalidVideo => 'The video is damaged or its format is not supported. Use MP4 (H.264), MOV, or WebM.';

  @override
  String get errorVideoTooLong => 'The video is too long. Trim it, then send it again.';

  @override
  String get errorMalwareDetected => 'The file was rejected because the virus scanner found harmful content.';

  @override
  String get errorScannerUnavailable => 'File checking is unavailable right now. Try sending again shortly.';

  @override
  String supportQueueEta(int minutes) {
    return 'Estimated wait ± $minutes min';
  }

  @override
  String get supportIntakeTitle => 'Before you start';

  @override
  String get supportIntakeHint => 'Answer a few quick questions so our agent can help you right away.';

  @override
  String get supportIntakeSubmit => 'Start chat';

  @override
  String get supportIntakeOptional => 'optional';

  @override
  String get supportIntakePickDate => 'Pick a date';

  @override
  String get supportIntakeRequired => 'This field is required.';

  @override
  String supportIntakeTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get supportIntakeNumber => 'Enter a number, for example 1500 or 12.5.';

  @override
  String get supportIntakeDate => 'Pick a valid date.';

  @override
  String get supportIntakeChoice => 'Choose one option.';

  @override
  String get errorIntakeRequired => 'Please answer the required questions first.';

  @override
  String get errorInvalidIntakeAnswers => 'Some answers are not valid. Please check them again.';

  @override
  String get supportIncidentInfo => 'Service notice';

  @override
  String get supportIncidentWarning => 'Service disruption';

  @override
  String get supportIncidentCritical => 'Major disruption';

  @override
  String get supportIncidentMore => 'Learn more';

  @override
  String get supportIncidentDismiss => 'Dismiss notice';

  @override
  String get supportLeaveMessage => 'Leave a message';

  @override
  String get supportLeaveMessageTitle => 'Support is closed right now';

  @override
  String get supportLeaveMessageHint => 'Leave a message now. Your ticket is saved and answered when we open.';

  @override
  String get supportLeaveMessageArticles => 'While you wait, these articles may answer your question.';

  @override
  String get supportSurveyReasons => 'What went wrong?';

  @override
  String get supportSurveyReasonsHint => 'You can choose more than one.';

  @override
  String get supportRateBad => 'Not satisfied';

  @override
  String get supportRateOkay => 'Okay';

  @override
  String get supportRateGood => 'Satisfied';

  @override
  String get supportReplySuggestions => 'Suggested replies';

  @override
  String get supportTranscriptDownload => 'Download transcript';

  @override
  String get supportTranscriptSaved => 'Transcript saved.';

  @override
  String get supportTranscriptTitle => 'Customer support chat transcript';

  @override
  String get supportTranscriptTicket => 'Ticket';

  @override
  String get supportTranscriptTopic => 'Topic';

  @override
  String get supportTranscriptCreated => 'Opened';

  @override
  String get supportTranscriptResolved => 'Resolved';

  @override
  String get supportTranscriptClosed => 'Closed';

  @override
  String get supportTranscriptCustomer => 'You';

  @override
  String get supportTranscriptAgent => 'Agent';

  @override
  String get supportTranscriptSystem => 'System';

  @override
  String get supportTranscriptDeleted => '(message deleted)';

  @override
  String get supportTranscriptAttachments => 'Attachments';

  @override
  String get supportTranscriptEmpty => '(no messages)';

  @override
  String get supportTranscriptFilePrefix => 'transcript';

  @override
  String get errorTicketActive => 'The transcript is available once the ticket is finished.';

  @override
  String get errorSurveyChanged => 'The survey was just updated. Close the dialog and rate again.';

  @override
  String get guestSupportEntry => 'Can\'t sign in? Contact support';

  @override
  String get guestSupportTitle => 'Contact support';

  @override
  String get guestSupportFormTitle => 'Can\'t sign in to your account?';

  @override
  String get guestSupportFormHint => 'Tell us what happened, no sign-in needed. Support replies on this page.';

  @override
  String get guestSupportSecurityTitle => 'Keep your account safe';

  @override
  String get guestSupportSecurityNote =>
      'Support never asks for your password, PIN, or OTP. Password/PIN resets are only sent to the email registered on your account.';

  @override
  String get guestSupportName => 'Full name';

  @override
  String get guestSupportLoginId => 'Login ID';

  @override
  String get guestSupportLoginIdHint => 'Uppercase, for example BUDI01';

  @override
  String get guestSupportProblem => 'What is the problem?';

  @override
  String get guestSupportDescription => 'Describe the problem';

  @override
  String get guestSupportDescriptionHint =>
      'For example: forgot my PIN after changing phones. Do not write your password, PIN, or OTP.';

  @override
  String get guestSupportSubmit => 'Send complaint';

  @override
  String get guestSupportNameRequired => 'Enter your name.';

  @override
  String guestSupportNameLength(int min, int max) {
    return 'Name must be $min–$max characters.';
  }

  @override
  String guestSupportLoginIdInvalid(int max) {
    return 'Login ID may only contain letters A–Z, digits, dots, underscores, @, and hyphens (max. $max characters).';
  }

  @override
  String get guestSupportProblemRequired => 'Choose the type of problem.';

  @override
  String get guestSupportDescriptionRequired => 'Describe the problem.';

  @override
  String guestSupportDescriptionLength(int min, int max) {
    return 'Describe the problem ($min–$max characters).';
  }

  @override
  String guestSupportTicket(String number) {
    return 'Complaint #$number';
  }

  @override
  String get guestSupportEnd => 'End';

  @override
  String get guestSupportEndConfirm => 'End this complaint? The conversation can no longer be opened from this device.';

  @override
  String get guestSupportReconnecting => 'Connection lost. Retrying…';

  @override
  String guestSupportSessionSaved(String time) {
    return 'You can come back to this conversation until $time.';
  }

  @override
  String guestSupportSessionMemory(String time) {
    return 'Keep the app open: this conversation is lost if you close the app. The session is valid until $time.';
  }

  @override
  String get guestSupportAttachment => 'Attachments can be opened after you sign in to the app.';

  @override
  String guestSupportEndedResolved(String number) {
    return 'Complaint #$number is resolved. If you still need help, start a new complaint.';
  }

  @override
  String guestSupportEndedClosed(String number) {
    return 'Complaint #$number is closed. If you still need help, start a new complaint.';
  }

  @override
  String get guestSupportEndedExpired => 'The complaint session has ended. Please start a new complaint.';

  @override
  String guestSupportEndedByYou(String number) {
    return 'You ended complaint #$number.';
  }

  @override
  String get guestSupportNew => 'New complaint';

  @override
  String get guestSupportDisabled =>
      'Complaints without signing in are not available right now. Please try again later or contact a branch office.';

  @override
  String get guestErrorRateLimited => 'Too many complaints from this device. Please try again later.';

  @override
  String get guestErrorLoginLimit =>
      'There have been many complaints for this Login ID today. Try again tomorrow or contact a branch office.';

  @override
  String get guestErrorMessageRate => 'Too many messages. Wait a moment, then send again.';

  @override
  String get guestErrorTicketNotActive => 'This complaint is finished. Start a new complaint if you still need help.';

  @override
  String get guestErrorSessionExpired => 'The complaint session has ended. Please start a new complaint.';

  @override
  String guestErrorInvalidMessage(int max) {
    return 'Messages must be 1–$max characters.';
  }

  @override
  String get feedForYou => 'For you';

  @override
  String get feedTop => 'Top';

  @override
  String get feedMedia => 'Charts & media';

  @override
  String get feedOfficial => 'Official';

  @override
  String get feedForYouEmpty => 'Nothing to recommend yet. Follow people, stocks, or indices to tune this feed.';

  @override
  String get feedOfficialEmpty => 'No posts from official accounts yet.';

  @override
  String get feedMediaEmpty => 'No charts or images here yet.';

  @override
  String get feedWatchlistEmpty => 'No discussions for your watchlist yet.';

  @override
  String get whoToFollow => 'Who to follow';

  @override
  String get whoToFollowEmpty => 'No suggestions right now.';

  @override
  String followedByMutual(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Followed by $count people you follow',
      one: 'Followed by 1 person you follow',
    );
    return '$_temp0';
  }

  @override
  String get officialAccount => 'Official account';

  @override
  String get marketMoodTitle => 'Market mood';

  @override
  String get marketMoodBullish => 'Leaning bullish';

  @override
  String get marketMoodBearish => 'Leaning bearish';

  @override
  String get marketMoodMixed => 'Mixed';

  @override
  String postsToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posts today',
      one: '1 post today',
      zero: 'No posts today',
    );
    return '$_temp0';
  }

  @override
  String bullishShare(int pct) {
    return '$pct% bullish';
  }

  @override
  String viewAllComments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'View all $count comments',
      one: 'View 1 comment',
    );
    return '$_temp0';
  }

  @override
  String get composeQuickImage => 'Image';

  @override
  String get composeQuickPoll => 'Poll';

  @override
  String get composeQuickCashtag => 'Stock';

  @override
  String get groupEventYou => 'You';

  @override
  String get groupEventYouObject => 'you';

  @override
  String groupEventAdded(String actor, String targets) {
    return '$actor added $targets';
  }

  @override
  String groupEventMore(String names, int count) {
    return '$names and $count others';
  }

  @override
  String groupEventRemoved(String actor, String target) {
    return '$actor removed $target';
  }

  @override
  String groupEventLeft(String actor) {
    return '$actor left';
  }

  @override
  String groupEventLeftNewOwner(String actor, String owner) {
    return '$actor left. $owner is now the group owner';
  }

  @override
  String groupEventPromoted(String actor, String target) {
    return '$actor made $target an admin';
  }

  @override
  String groupEventDemoted(String actor, String target) {
    return '$actor dismissed $target as admin';
  }

  @override
  String groupEventOwnerChanged(String actor, String target) {
    return '$actor made $target the group owner';
  }

  @override
  String groupEventRenamed(String actor, String name) {
    return '$actor renamed the group to \"$name\"';
  }

  @override
  String groupEventDescriptionChanged(String actor) {
    return '$actor changed the group description';
  }

  @override
  String groupEventDescriptionRemoved(String actor) {
    return '$actor removed the group description';
  }

  @override
  String groupEventPhotoChanged(String actor) {
    return '$actor changed the group photo';
  }

  @override
  String groupEventPhotoRemoved(String actor) {
    return '$actor removed the group photo';
  }

  @override
  String groupEventOnlyAdminsSend(String actor) {
    return '$actor allowed only admins to send messages';
  }

  @override
  String groupEventAllSend(String actor) {
    return '$actor allowed all members to send messages';
  }

  @override
  String groupEventOnlyAdminsEdit(String actor) {
    return '$actor allowed only admins to edit group info';
  }

  @override
  String groupEventAllEdit(String actor) {
    return '$actor allowed all members to edit group info';
  }

  @override
  String get groupInfo => 'Group info';

  @override
  String get groupDescription => 'Description';

  @override
  String get groupDescriptionEmpty => 'No group description yet';

  @override
  String get groupEditInfo => 'Edit group info';

  @override
  String get groupChangePhoto => 'Change group photo';

  @override
  String get groupRemovePhoto => 'Remove group photo';

  @override
  String get groupSettings => 'Group settings';

  @override
  String get groupOnlyAdminsSend => 'Only admins can send messages';

  @override
  String get groupOnlyAdminsEdit => 'Only admins can edit group info';

  @override
  String get groupAddMembers => 'Add members';

  @override
  String get groupAdd => 'Add';

  @override
  String get groupRoleOwner => 'Group owner';

  @override
  String get groupRoleAdmin => 'Admin';

  @override
  String get groupMakeAdmin => 'Make admin';

  @override
  String get groupDismissAdmin => 'Dismiss as admin';

  @override
  String get groupRemoveMember => 'Remove from group';

  @override
  String get groupMakeOwner => 'Make group owner';

  @override
  String get groupViewProfile => 'View profile';

  @override
  String groupRemoveConfirm(String name) {
    return 'Remove $name from the group?';
  }

  @override
  String groupMakeOwnerConfirm(String name) {
    return 'Make $name the group owner? You will become an admin.';
  }

  @override
  String get groupLeave => 'Leave group';

  @override
  String get groupLeaveConfirm => 'Leave this group?';

  @override
  String get groupAdminsOnlyNotice => 'Only admins can send messages in this group.';

  @override
  String get groupRemovedNotice => 'You are no longer a member of this group.';

  @override
  String get errorGroupAdminsOnly => 'Only admins can send messages in this group.';

  @override
  String get errorGroupAdminsOnlyEdit => 'Only admins can edit group info.';

  @override
  String get errorGroupMemberNotFound => 'This person is no longer in the group.';

  @override
  String notifTypeWatchlistDigestHintAt(String hour, String minute) {
    return 'Daily at $hour:$minute WIB';
  }

  @override
  String get followBack => 'Follow back';

  @override
  String get followersEmpty => 'No followers yet.';

  @override
  String get followingEmpty => 'Not following anyone yet.';

  @override
  String get indexLabel => 'Index';

  @override
  String indexFeedEmpty(String code) {
    return 'No discussion about \$$code yet.';
  }

  @override
  String indexAliases(String aliases) {
    return 'Also written as $aliases';
  }

  @override
  String get indexRoomClosed => 'Room closed';

  @override
  String get indexListEmpty => 'No indices yet.';

  @override
  String indexBullishPct(int pct) {
    return '$pct% bullish';
  }

  @override
  String get errorRoomDisabled => 'The discussion room for this code is closed.';

  @override
  String get errorFeedFilter => 'This feed tab is not available right now.';

  @override
  String get pinChat => 'Pin chat';

  @override
  String get unpinChat => 'Unpin chat';

  @override
  String get errorPinLimit => 'You have reached the pinned chat limit. Unpin another chat first.';

  @override
  String get hideChat => 'Delete chat';

  @override
  String get hideChatConfirm =>
      'The chat and its history will be removed from your device. Other members are not affected.';

  @override
  String get deleteGroup => 'Delete group';

  @override
  String get deleteGroupConfirm => 'The group will be deleted for all members and cannot be restored.';

  @override
  String get chatHiddenNotice => 'This chat was removed from your list.';

  @override
  String get groupDeletedNotice => 'This group has been deleted.';

  @override
  String groupDeletedBy(String name) {
    return '$name deleted this group.';
  }

  @override
  String get editingMessage => 'Editing message';

  @override
  String get cancelEdit => 'Cancel edit';

  @override
  String get errorCannotHideSupport => 'Support chats cannot be deleted.';

  @override
  String get errorNotGroup => 'Only groups can be deleted.';

  @override
  String get errorSupportMessageLocked => 'Messages in support chats cannot be changed or deleted.';

  @override
  String get errorNotEditable => 'This message cannot be edited.';

  @override
  String get errorEditWindowClosed => 'The time to edit this message has passed.';

  @override
  String get chatLeftNotice => 'You left this chat.';

  @override
  String get tradeShareTitle => 'Share trade activity';

  @override
  String get tradeShareIntro =>
      'Your subscribers get a notification when your orders are matched. This is not a recommendation and no order is placed for them.';

  @override
  String get tradeShareUnavailable => 'Trade sharing is not available right now.';

  @override
  String get tradeShareStatusNone => 'Not applied';

  @override
  String get tradeShareStatusPending => 'Under review';

  @override
  String get tradeShareStatusActive => 'Active';

  @override
  String get tradeShareStatusPaused => 'Paused';

  @override
  String get tradeShareStatusSuspended => 'Suspended';

  @override
  String get tradeShareStatusRejected => 'Rejected';

  @override
  String get tradeShareStatusRevoked => 'Revoked';

  @override
  String get tradeShareStatusWithdrawn => 'Stopped';

  @override
  String get tradeShareHintNone => 'Apply to share your matched trades with your subscribers.';

  @override
  String get tradeShareHintPending => 'Your application is being reviewed by Compliance.';

  @override
  String tradeShareHintActive(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes minutes', one: '1 minute');
    return 'Your trades are shared with subscribers $_temp0 after they match.';
  }

  @override
  String get tradeShareHintPaused => 'Sharing is paused. Your subscribers stay and get notified again when you resume.';

  @override
  String get tradeShareHintPausedSystem => 'Paused automatically because no account can be shared.';

  @override
  String get tradeShareHintSuspended => 'Suspended by Compliance. You cannot resume it yourself.';

  @override
  String get tradeShareHintRejected => 'Your application was rejected.';

  @override
  String get tradeShareHintRevoked => 'Your trade sharing permission was revoked.';

  @override
  String get tradeShareHintWithdrawn => 'You stopped sharing your trades.';

  @override
  String tradeShareSuspendedUntil(String date) {
    return 'Suspended until $date.';
  }

  @override
  String tradeShareReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String tradeShareCooldown(String date) {
    return 'You can apply again from $date.';
  }

  @override
  String get tradeShareChecks => 'Requirements';

  @override
  String get tradeShareCheckFeature => 'Trade sharing is available';

  @override
  String get tradeShareCheckPilot => 'Invited to the pilot';

  @override
  String get tradeShareCheckPilotHint => 'Applications are currently open to invited customers only.';

  @override
  String get tradeShareCheckProfile => 'Regular customer profile';

  @override
  String get tradeShareCheckProfileHint => 'Guest, official, and staff accounts cannot apply.';

  @override
  String get tradeShareCheckSanction => 'No active moderation sanction';

  @override
  String get tradeShareCheckSanctionHint => 'Wait until your moderation sanction ends.';

  @override
  String get tradeShareCheckAge => 'Profile is old enough';

  @override
  String get tradeShareCheckAgeHint => 'Your community profile is too new.';

  @override
  String get tradeShareCheckCooldown => 'Not in a waiting period';

  @override
  String get tradeShareCheckAccount => 'Has an active linked account';

  @override
  String tradeShareCheckAccountHint(String host) {
    return 'Open the community from the $host app while signed in to your account.';
  }

  @override
  String get tradeShareCheckTerms => 'Terms are available';

  @override
  String get tradeShareCheckTermsHint => 'The terms have not been published yet.';

  @override
  String get tradeShareAccounts => 'Shared accounts';

  @override
  String get tradeShareAccountsHint => 'Only active accounts can be selected.';

  @override
  String get tradeShareAccountActive => 'Active';

  @override
  String get tradeShareAccountUnlinked => 'No longer linked';

  @override
  String get tradeShareAccountExpired => 'Expired';

  @override
  String get tradeShareAccountSharedLink => 'Linked to another profile';

  @override
  String get tradeShareAccountExcluded => 'Not allowed to be shared';

  @override
  String get tradeShareShowPrice => 'Show price';

  @override
  String get tradeShareShowLot => 'Show lots';

  @override
  String get tradeShareShowLotHint => 'Lots reveal the size of your position.';

  @override
  String get tradeShareForcedHidden => 'Hidden by Compliance';

  @override
  String get tradeShareDelay => 'Notification delay';

  @override
  String tradeShareDelayHint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes minutes', one: '1 minute');
    return 'Notifications are sent at least $_temp0 after the trade.';
  }

  @override
  String tradeShareMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count minutes', one: '1 minute');
    return '$_temp0';
  }

  @override
  String get tradeShareSubscribeMode => 'Subscription mode';

  @override
  String get tradeShareModeAuto => 'Automatic';

  @override
  String get tradeShareModeApproval => 'Needs approval';

  @override
  String get tradeShareModeApprovalHint => 'You approve or decline each subscription request.';

  @override
  String get tradeSharePreview => 'Notification preview';

  @override
  String tradeSharePreviewBuy(String name, String stock) {
    return '$name bought \$$stock';
  }

  @override
  String tradeSharePreviewSell(String name, String stock) {
    return '$name sold \$$stock';
  }

  @override
  String tradeShareLots(String lots) {
    return '$lots lots';
  }

  @override
  String tradeShareLotsOf(String lots, String total) {
    return '$lots of $total lots';
  }

  @override
  String get tradeSharePartial => 'partial';

  @override
  String get tradeShareTerms => 'Trade Sharing Terms';

  @override
  String get tradeShareReadTerms => 'Read the terms';

  @override
  String get tradeShareAcceptTerms => 'I have read and agree to the Trade Sharing Terms';

  @override
  String get tradeShareSubmit => 'Apply';

  @override
  String get tradeShareSave => 'Save changes';

  @override
  String get tradeSharePause => 'Pause';

  @override
  String get tradeShareResume => 'Resume';

  @override
  String get tradeShareWithdraw => 'Stop sharing';

  @override
  String get tradeShareWithdrawConfirm =>
      'Stop sharing your trades? All subscriptions end and you need to apply again to share later.';

  @override
  String get tradeShareScopeTitle => 'Change what is shared?';

  @override
  String get tradeShareScopeConfirm =>
      'Changing accounts, price, or lots changes what subscribers see. The change is recorded and applies to your next orders.';

  @override
  String get tradeShareConfirm => 'Yes, change';

  @override
  String get tradeShareSubmitted => 'Application sent. Waiting for review.';

  @override
  String get tradeShareSaved => 'Settings saved.';

  @override
  String get tradeShareMySubscribers => 'My subscribers';

  @override
  String tradeShareSubscriberCounts(int active, int pending) {
    return '$active active · $pending waiting';
  }

  @override
  String get tradeShareBadge => 'Shares trades';

  @override
  String get tradeBellSubscribe => 'Trade alerts';

  @override
  String get tradeBellPending => 'Waiting for approval';

  @override
  String get tradeBellActive => 'Subscribed';

  @override
  String get tradeBellMuted => 'Muted';

  @override
  String get tradeBellUnavailable => 'Trade alerts unavailable';

  @override
  String get tradeMute => 'Mute trade alerts';

  @override
  String get tradeUnmute => 'Unmute trade alerts';

  @override
  String get tradeUnsubscribe => 'Unsubscribe';

  @override
  String get tradeCancelRequest => 'Cancel request';

  @override
  String tradeUnsubscribeConfirm(String name) {
    return 'Stop getting trade alerts from $name?';
  }

  @override
  String get tradeRequestSent => 'Request sent. Waiting for the trader to approve.';

  @override
  String tradeSubscribed(String name) {
    return 'You will get trade alerts from $name.';
  }

  @override
  String get tradeRiskTitle => 'Risk statement';

  @override
  String get tradeRiskAccept =>
      'I understand this is not a recommendation and investment decisions are my own responsibility';

  @override
  String get tradeRiskSubscribe => 'Agree & subscribe';

  @override
  String get tradeNotSharingNow => 'This trader is not sharing trades right now.';

  @override
  String get tradeBlockedSelf => 'You cannot subscribe to yourself.';

  @override
  String get tradeBlockedNotCustomer => 'Only customers can subscribe.';

  @override
  String tradeBlockedNoAccount(String host) {
    return 'Link your $host account to subscribe.';
  }

  @override
  String get tradeBlockedSanctioned => 'Your account has an active sanction.';

  @override
  String get tradeBlockedBlocked => 'Not available for this account.';

  @override
  String get tradeBlockedNotFollowing => 'Follow this trader to subscribe to trade alerts.';

  @override
  String get tradeBlockedRisk => 'The risk statement is not available yet.';

  @override
  String get tradeSubscriptionsTitle => 'Trade subscriptions';

  @override
  String get tradeSubscriptionsEmpty => 'You are not subscribed to any trader.';

  @override
  String get tradeActivityFeed => 'Trade activity';

  @override
  String get tradeActivityEmpty => 'No trade activity yet.';

  @override
  String get tradeActivityTitle => 'Trade activity details';

  @override
  String get tradeActivityDisclaimer =>
      'This is not a recommendation. Investment decisions are your own responsibility.';

  @override
  String get tradeSideBuy => 'Buy';

  @override
  String get tradeSideSell => 'Sell';

  @override
  String get tradeActivitySide => 'Side';

  @override
  String get tradeActivityStock => 'Stock';

  @override
  String get tradeActivityVolume => 'Volume';

  @override
  String get tradeActivityPrice => 'Price';

  @override
  String get tradeActivityTime => 'Completed';

  @override
  String get tradeActivityHidden => 'Hidden by the trader';

  @override
  String get tradeActivityPartial => 'Partially filled';

  @override
  String get tradeActivityAdditional => 'Additional fill of an order shared before';

  @override
  String tradeOpenStock(String stock) {
    return 'Open \$$stock';
  }

  @override
  String get tradeSubscribersTitle => 'Trade subscribers';

  @override
  String get tradeSubscribersRequests => 'Requests';

  @override
  String get tradeSubscribersActive => 'Subscribers';

  @override
  String get tradeSubscribersEmpty => 'No subscribers yet.';

  @override
  String get tradeRequestsEmpty => 'No subscription requests.';

  @override
  String get tradeApprove => 'Approve';

  @override
  String get tradeDecline => 'Decline';

  @override
  String get tradeRemoveSubscriber => 'Remove';

  @override
  String tradeRemoveSubscriberConfirm(String name) {
    return 'Remove $name from your trade subscribers?';
  }

  @override
  String tradeRequestExpires(String date) {
    return 'Expires $date';
  }

  @override
  String tradeSubscribedSince(String date) {
    return 'Subscribed since $date';
  }

  @override
  String get notifTypeTradeActivity => 'Trade activity';

  @override
  String get notifTypeTradeActivityHint => 'Trades from traders you subscribe to';

  @override
  String get notifTypeTradeShare => 'Trade sharing';

  @override
  String get notifTypeTradeShareHint => 'Application status and subscription requests';

  @override
  String get notifFilterAll => 'All';

  @override
  String get notifFilterTrade => 'Trades';

  @override
  String get notifTradeEmpty => 'No trade notifications yet.';

  @override
  String get notifTradeApproved => 'Trade sharing approved';

  @override
  String get notifTradeApprovedBody => 'Your subscribers now receive your trade notifications.';

  @override
  String get notifTradeRejected => 'Trade sharing application rejected';

  @override
  String get notifTradeSuspended => 'Trade sharing suspended';

  @override
  String get notifTradeRevoked => 'Trade sharing revoked';

  @override
  String get notifTradeReinstated => 'Trade sharing reinstated';

  @override
  String get notifTradeAutoPaused => 'Trade sharing paused';

  @override
  String get notifTradeAutoPausedBody => 'No account can be shared.';

  @override
  String get notifTradeAutoResumed => 'Trade sharing resumed';

  @override
  String get notifTradeAutoResumedBody => 'Your account is linked again.';

  @override
  String notifTradeRequest(String name) {
    return '$name wants to subscribe to your trades';
  }

  @override
  String get notifTradeRequestBody => 'Tap to approve or decline.';

  @override
  String notifTradeRequestApproved(String name) {
    return '$name approved your trade subscription';
  }

  @override
  String get notifTradeUpdate => 'Trade sharing update';

  @override
  String get errorTradeNotEligible => 'You do not meet the trade sharing requirements yet.';

  @override
  String get errorTradeTermsOutdated => 'The terms were updated. Please read and accept them again.';

  @override
  String get errorTradeAlreadyApplied => 'Your application is still in progress.';

  @override
  String get errorTradeNotSharing => 'You are not registered as a trader.';

  @override
  String get errorTradeNotActive => 'Trade sharing is not active.';

  @override
  String get errorTradeNotPaused => 'Trade sharing is not paused.';

  @override
  String get errorTradeNoAccounts => 'No active account can be shared.';

  @override
  String get errorTradeAccountsRequired => 'Select at least one account.';

  @override
  String get errorTradeAccountNotEligible => 'One of the accounts cannot be shared.';

  @override
  String get errorTradeInvalidDelay => 'The delay is outside the allowed range.';

  @override
  String get errorTradeRiskOutdated => 'The risk statement was updated. Please read and accept it again.';

  @override
  String get errorTradeAlreadySubscribed => 'You are already subscribed to this trader.';

  @override
  String get errorTradeSubscriptionLimit => 'You reached the maximum number of traders you can subscribe to.';

  @override
  String get errorTradeSubscriptionNotFound => 'Subscription not found.';

  @override
  String get errorTradeActivityNotFound => 'Trade activity not found.';

  @override
  String get errorTradeNotTrader => 'Only traders can see subscribers.';

  @override
  String get commentAudienceTitle => 'Who can comment';

  @override
  String get commentAudienceAccountTitle => 'Allow comments from';

  @override
  String get commentAudienceAccountHint =>
      'Used as the starting choice for new posts. Published posts keep their setting.';

  @override
  String get commentAudienceSection => 'Comments';

  @override
  String get commentAudienceEveryone => 'Everyone';

  @override
  String get commentAudienceFollowing => 'People I follow';

  @override
  String get commentAudienceFollowers => 'My followers';

  @override
  String get commentAudienceFollowingAndFollowers => 'People I follow and my followers';

  @override
  String get commentAudienceOff => 'Turn off comments';

  @override
  String get commentAudienceOffHint => 'Existing comments are hidden and come back when comments are turned on.';

  @override
  String get commentAudienceSaved => 'Comment settings saved.';

  @override
  String get commentsTurnOff => 'Turn off comments';

  @override
  String get commentsTurnOn => 'Turn on comments';

  @override
  String get commentsManage => 'Choose who can comment';

  @override
  String get commentsTurnedOff => 'Comments turned off.';

  @override
  String get commentsTurnedOn => 'Comments turned on.';

  @override
  String get commentsDisabled => 'Comments are turned off';

  @override
  String get commentsDisabledOwner => 'Comments are turned off. Turn them back on from the post menu.';

  @override
  String commentsOnlyFollowing(String name) {
    return 'Only people $name follows can comment';
  }

  @override
  String commentsOnlyFollowers(String name) {
    return 'Only $name\'s followers can comment';
  }

  @override
  String commentsOnlyFollowingAndFollowers(String name) {
    return 'Only $name\'s followers and people they follow can comment';
  }

  @override
  String get commentsUnavailable => 'You can\'t comment on this post';

  @override
  String get errorCommentsOff => 'Comments on this post have been turned off.';

  @override
  String get errorShareLinksDisabled => 'Share links are not enabled yet.';

  @override
  String get errorCommentsRestricted => 'You\'re not among the people who can comment on this post.';

  @override
  String get errorInvalidCommentAudience => 'That choice for who can comment isn\'t valid.';

  @override
  String get commentsAllOffTitle => 'Turn off comments on all posts';

  @override
  String get commentsAllOffHint => 'Applies to old and new posts. Existing comments are hidden, not deleted.';

  @override
  String get commentsAllOffNote =>
      'Comments are off on all posts. When you turn them back on, each post goes back to its own setting.';

  @override
  String get commentsAllOffSaved => 'Comments turned off on all posts.';

  @override
  String get commentsAllOnSaved => 'Comments turned back on. Each post goes back to its own setting.';

  @override
  String get commentsDisabledByAccount =>
      'Comments are off on all your posts. Turn them back on in community settings.';

  @override
  String get commentAudienceAllOffLabel => 'Off in settings';

  @override
  String get errorInvalidCommentSetting => 'That comment setting isn\'t valid.';

  @override
  String get noticeTitle => 'Information';

  @override
  String get noticeUnavailable => 'This information is no longer available.';

  @override
  String get noticeLevelInfo => 'Info';

  @override
  String get noticeLevelWarning => 'Warning';

  @override
  String get noticeLevelCritical => 'Important';

  @override
  String noticeSentAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifNamesTwo(String first, String second) {
    return '$first and $second';
  }

  @override
  String notifNamesMany(String first, String second, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: '$first, $second and $others others',
      one: '$first, $second and 1 other',
    );
    return '$_temp0';
  }

  @override
  String notifNamesMore(String first, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: '$first and $others others',
      one: '$first and 1 other',
    );
    return '$_temp0';
  }

  @override
  String notifLikedPost(String names) {
    return '$names liked your post';
  }

  @override
  String notifLikedComment(String names) {
    return '$names liked your comment';
  }

  @override
  String notifCommentedPost(String names) {
    return '$names commented on your post';
  }

  @override
  String notifRepliedComment(String names) {
    return '$names replied to your comment';
  }

  @override
  String notifFollowedYou(String names) {
    return '$names started following you';
  }

  @override
  String get dropFilesHere => 'Drop files here to send';

  @override
  String get reactionYou => 'You';

  @override
  String reactionYouAndOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You and $count others',
      one: 'You and 1 other',
    );
    return '$_temp0';
  }

  @override
  String get reactionPick => 'Choose a reaction';

  @override
  String get reactionsTitle => 'Reactions';

  @override
  String reactorsAll(int count) {
    return 'All ($count)';
  }

  @override
  String get reactorsEmpty => 'No reactions yet';

  @override
  String get reactorsShow => 'See who reacted';

  @override
  String get errorPostReactionsUnavailable => 'Reactions are not available yet';

  @override
  String notifReactedPost(String names, String emoji) {
    return '$names reacted $emoji to your post';
  }

  @override
  String get infoCardAutoSummary => 'Auto summary';

  @override
  String get quoteAction => 'Quote';

  @override
  String get quoteComposeTitle => 'Quote post';

  @override
  String get quoteHint => 'Add your take';

  @override
  String get quotedPostUnavailable => 'This post is unavailable.';

  @override
  String get quotedPostLabel => 'Quoted post';

  @override
  String get quotesTitle => 'Quotes';

  @override
  String get quotesEmpty => 'Nobody has quoted this post yet.';

  @override
  String get quotesLoadMore => 'Load more';

  @override
  String quotesShow(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'View $count quotes', one: 'View 1 quote');
    return '$_temp0';
  }

  @override
  String get notifTypeQuote => 'Quotes';

  @override
  String notifQuotedPost(String names) {
    return '$names quoted your post';
  }

  @override
  String get errorQuotedPostNotFound => 'The quoted post is no longer available.';

  @override
  String get errorQuoteNotAllowed => 'The author limits who can reply, so this post can\'t be quoted.';

  @override
  String get errorQuoteUnsupported => 'The server doesn\'t support quoting posts yet.';

  @override
  String get priceAlertsTitle => 'Price alerts';

  @override
  String get priceAlertSet => 'Set alert';

  @override
  String priceAlertFormTitle(String code) {
    return 'Set an alert for $code';
  }

  @override
  String priceAlertEditTitle(String code) {
    return 'Edit alert for $code';
  }

  @override
  String get priceAlertLastPrice => 'Last price';

  @override
  String get priceAlertClosePrice => 'Closing price';

  @override
  String get priceAlertNoQuote => 'No price is available for this stock yet.';

  @override
  String get priceAlertSuspended => 'Suspended';

  @override
  String get priceAlertKindLabel => 'Condition';

  @override
  String get priceAlertKindAbove => 'Price rises to';

  @override
  String get priceAlertKindBelow => 'Price falls to';

  @override
  String get priceAlertKindDayChange => 'Daily change';

  @override
  String get priceAlertKindRefChange => 'From a reference price';

  @override
  String get priceAlertTargetLabel => 'Target price';

  @override
  String get priceAlertPercentLabel => 'Change (%)';

  @override
  String get priceAlertPercentHint => '0.5 to 100';

  @override
  String get priceAlertRefLabel => 'Reference price';

  @override
  String get priceAlertRefHint => 'For example, your buy price';

  @override
  String get priceAlertDayChangeHint => 'Compared with the previous trading day\'s close.';

  @override
  String get priceAlertDirectionUp => 'Up';

  @override
  String get priceAlertDirectionDown => 'Down';

  @override
  String get priceAlertDirectionBoth => 'Up or down';

  @override
  String get priceAlertExpiryLabel => 'Valid for';

  @override
  String priceAlertExpiryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days days', one: '1 day');
    return '$_temp0';
  }

  @override
  String get priceAlertNoteLabel => 'Note (optional)';

  @override
  String get priceAlertNoteHint => 'For example: check the earnings report';

  @override
  String priceAlertActiveCount(int active, int max) {
    return '$active of $max active alerts';
  }

  @override
  String priceAlertLimitReached(int max) {
    return 'You already have $max active alerts. Delete one before setting a new alert.';
  }

  @override
  String get priceAlertProblemPercent => 'Enter 0.5 to 100 with at most one decimal place.';

  @override
  String priceAlertProblemNote(int max) {
    return 'Notes can be up to $max characters.';
  }

  @override
  String priceAlertCreated(String code) {
    return 'Alert for $code is set';
  }

  @override
  String get priceAlertUpdated => 'Alert updated';

  @override
  String get priceAlertView => 'View';

  @override
  String get priceAlertDisclaimer =>
      'You\'ll get a notification when the price meets the condition. Prices can be slightly delayed, and alerts aren\'t trading advice.';

  @override
  String get priceAlertsActive => 'Active';

  @override
  String get priceAlertsHistory => 'History';

  @override
  String get priceAlertsEmpty => 'No active alerts. Set one from a stock page.';

  @override
  String get priceAlertsHistoryEmpty => 'No alert history yet.';

  @override
  String get priceAlertsUnavailable => 'Price alerts aren\'t available yet.';

  @override
  String priceAlertConditionAbove(String price) {
    return 'Price ≥ $price';
  }

  @override
  String priceAlertConditionBelow(String price) {
    return 'Price ≤ $price';
  }

  @override
  String priceAlertConditionDayUp(String percent) {
    return 'Up $percent today';
  }

  @override
  String priceAlertConditionDayDown(String percent) {
    return 'Down $percent today';
  }

  @override
  String priceAlertConditionDayBoth(String percent) {
    return 'Up/down $percent today';
  }

  @override
  String priceAlertConditionRefUp(String percent, String price) {
    return '+$percent from reference $price';
  }

  @override
  String priceAlertConditionRefDown(String percent, String price) {
    return '−$percent from reference $price';
  }

  @override
  String priceAlertConditionRefBoth(String percent, String price) {
    return '±$percent from reference $price';
  }

  @override
  String priceAlertSinceRef(String change) {
    return '$change since reference';
  }

  @override
  String priceAlertNow(String price) {
    return 'Now $price';
  }

  @override
  String priceAlertExpiresOn(String date) {
    return 'Valid until $date';
  }

  @override
  String priceAlertEndedOn(String date) {
    return 'Ended $date';
  }

  @override
  String priceAlertTriggeredAt(String price, String time) {
    return 'Triggered at $price · $time';
  }

  @override
  String get priceAlertStatusActive => 'Active';

  @override
  String get priceAlertStatusTriggered => 'Triggered';

  @override
  String get priceAlertStatusExpired => 'Expired';

  @override
  String get priceAlertStatusVoid => 'Cancelled';

  @override
  String get priceAlertVoidCorporateAction =>
      'Cancelled because a corporate action changed the exchange reference price.';

  @override
  String get priceAlertReactivate => 'Turn on again';

  @override
  String get priceAlertReactivated => 'Alert is on again';

  @override
  String get priceAlertDeleteConfirm => 'Delete this alert?';

  @override
  String get priceAlertDeleted => 'Alert deleted';

  @override
  String get notifTypePriceAlert => 'Price alert';

  @override
  String get errorPriceAlertsDisabled => 'Price alerts aren\'t available yet.';

  @override
  String get errorInvalidPriceAlert => 'This alert isn\'t valid. Check it and try again.';

  @override
  String get errorAlertIndexNotAllowed => 'Price alerts are for stocks only, not indices.';

  @override
  String get errorAlertStockExcluded => 'Alerts aren\'t available for this stock.';

  @override
  String get errorInvalidAlertPrice => 'The target price must match the IDX tick size.';

  @override
  String get errorInvalidAlertPercent => 'The percentage must be 0.5 to 100 with one decimal place.';

  @override
  String get errorAlertRefRequired => 'No price is available for this stock yet. Enter a reference price.';

  @override
  String get errorInvalidAlertRef => 'The reference price must match the IDX tick size.';

  @override
  String get errorInvalidAlertExpiry => 'Choose one of the available durations.';

  @override
  String get errorInvalidAlertNote => 'Notes can be up to 120 characters.';

  @override
  String get errorAlertAlreadyMet => 'The current price already meets this condition.';

  @override
  String get errorPriceAlertLimit => 'You\'ve reached your limit of active alerts.';

  @override
  String get errorPriceAlertStockLimit => 'You\'ve reached the limit of active alerts for this stock.';

  @override
  String get errorPriceAlertStocksLimit => 'You\'ve reached the limit of stocks with alerts.';

  @override
  String get errorPriceAlertNotFound => 'Alert not found.';

  @override
  String errorAlertAlreadyMetPrice(String code, String price) {
    return '$code is at $price now, so this alert is already met.';
  }

  @override
  String errorAlertAlreadyMetMove(String code, String change) {
    return '$code has already moved $change today, so this alert is already met.';
  }

  @override
  String get errorRiskOutdated => 'The risk statement was updated. Read it again before continuing.';

  @override
  String get errorTermsOutdated => 'The Terms & Conditions were updated. Read them again before continuing.';

  @override
  String get errorCannotSubscribe => 'You can\'t subscribe to this trader right now.';

  @override
  String get errorSubscriptionNotFound => 'Subscription not found.';

  @override
  String get errorNotEligible => 'You don\'t meet the requirements for this yet.';

  @override
  String get errorAlreadyApplied => 'Your application or participation is still in progress.';

  @override
  String get errorConfirmationRequired => 'This change needs your confirmation first.';

  @override
  String get errorCommentNotFound => 'Comment not found.';

  @override
  String notifIdeaResult(String code, String status) {
    return '$code idea: $status';
  }

  @override
  String notifIdeaMove(String change) {
    return 'Price $change from the reference price.';
  }

  @override
  String notifIdeaMoveDays(int days, String change) {
    return 'After $days trading days, price $change from the reference price.';
  }

  @override
  String get notifAppealSanctionLifted => 'Your sanction has been lifted.';

  @override
  String get notifAppealContentRestored => 'Your content has been restored.';

  @override
  String get notifAppealUpheld => 'The moderation decision stands.';

  @override
  String get tradeShareCheckOther => 'Other requirement';

  @override
  String get supportKindOther => 'sensitive data';

  @override
  String get errorTooManyLinks => 'This text has too many links.';

  @override
  String errorTooManyLinksMax(int max) {
    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'You can add up to $max links per text.',
      one: 'You can add 1 link per text.',
    );
    return '$_temp0';
  }

  @override
  String get errorTooManyMentions => 'This text mentions too many people.';

  @override
  String errorTooManyMentionsMax(int max) {
    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'You can mention up to $max people per text.',
      one: 'You can mention 1 person per text.',
    );
    return '$_temp0';
  }

  @override
  String get errorTooManyStockTags => 'This text tags too many stocks.';

  @override
  String errorTooManyStockTagsMax(int max) {
    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'You can tag up to $max stocks per text.',
      one: 'You can tag 1 stock per text.',
    );
    return '$_temp0';
  }

  @override
  String get errorSubscriptionLimit => 'You\'ve reached your trader subscription limit.';

  @override
  String errorSubscriptionLimitMax(int max) {
    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'You can subscribe to up to $max traders.',
      one: 'You can subscribe to 1 trader.',
    );
    return '$_temp0';
  }

  @override
  String errorPriceAlertLimitMax(int max) {
    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'You can have up to $max active alerts.',
      one: 'You can have 1 active alert.',
    );
    return '$_temp0';
  }

  @override
  String errorPriceAlertStockLimitMax(int max) {
    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'You can have up to $max active alerts per stock.',
      one: 'You can have 1 active alert per stock.',
    );
    return '$_temp0';
  }

  @override
  String errorPriceAlertStocksLimitMax(int max) {
    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'You can set alerts on up to $max stocks.',
      one: 'You can set alerts on 1 stock.',
    );
    return '$_temp0';
  }

  @override
  String errorIdeaLimitMax(int max) {
    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'You can have up to $max active ideas.',
      one: 'You can have 1 active idea.',
    );
    return '$_temp0';
  }

  @override
  String errorIdeaFollowLimitMax(int max) {
    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'You can follow up to $max ideas.',
      one: 'You can follow 1 idea.',
    );
    return '$_temp0';
  }

  @override
  String errorPinLimitMax(int max) {
    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'You can pin up to $max chats. Unpin another chat first.',
      one: 'You can pin 1 chat. Unpin it first.',
    );
    return '$_temp0';
  }

  @override
  String errorTooManyTargetsMax(int max) {
    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'You can send to up to $max recipients at a time.',
      one: 'You can send to 1 recipient at a time.',
    );
    return '$_temp0';
  }

  @override
  String errorQueryTooShortMin(int min) {
    String _temp0 = intl.Intl.pluralLogic(
      min,
      locale: localeName,
      other: 'Type at least $min characters.',
      one: 'Type at least 1 character.',
    );
    return '$_temp0';
  }

  @override
  String errorEditWindowExpiredMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'This can only be edited within $minutes minutes of posting.',
      one: 'This can only be edited within 1 minute of posting.',
    );
    return '$_temp0';
  }

  @override
  String errorEditWindowClosedMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Messages can only be edited within $minutes minutes of sending.',
      one: 'Messages can only be edited within 1 minute of sending.',
    );
    return '$_temp0';
  }

  @override
  String errorAttachmentTooLargeMax(String size) {
    return 'The attachment is larger than the $size this chat allows.';
  }

  @override
  String errorAttachmentTooLongMax(int seconds) {
    return 'Videos can be up to $seconds seconds long. Send a shorter video.';
  }

  @override
  String errorIdeaTargetAbove(String price) {
    return 'For a bullish idea, the target must be above the last price ($price).';
  }

  @override
  String errorIdeaTargetBelow(String price) {
    return 'For a bearish idea, the target must be below the last price ($price).';
  }
}
