import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/src/app/community_builders.dart';
import 'package:rendezvous_community/src/app/community_feature_scope.dart';
import 'package:rendezvous_community/src/app/community_image_scope.dart';
import 'package:rendezvous_community/src/app/community_scope.dart';
import 'package:rendezvous_community/src/features/appeals/domain/entities/appeal.dart';
import 'package:rendezvous_community/src/features/appeals/presentation/widgets/community_appeals.dart';
import 'package:rendezvous_community/src/features/chat/domain/entities/chat_message.dart';
import 'package:rendezvous_community/src/features/chat/domain/entities/chat_room.dart';
import 'package:rendezvous_community/src/features/chat/domain/entities/message_extras.dart';
import 'package:rendezvous_community/src/features/chat/domain/entities/receipt.dart';
import 'package:rendezvous_community/src/features/chat/domain/entities/room_moderation.dart';
import 'package:rendezvous_community/src/features/chat/presentation/builders/community_chat_builders.dart';
import 'package:rendezvous_community/src/features/chat/presentation/builders/community_chat_details.dart';
import 'package:rendezvous_community/src/features/chat/presentation/cubit/chat_room_cubit.dart';
import 'package:rendezvous_community/src/features/chat/presentation/widgets/message_info_view.dart';
import 'package:rendezvous_community/src/features/chat/presentation/widgets/message_jump.dart';
import 'package:rendezvous_community/src/features/chat/presentation/widgets/receipt_icon.dart';
import 'package:rendezvous_community/src/features/chat/presentation/widgets/room_moderation.dart';
import 'package:rendezvous_community/src/features/chat/presentation/widgets/room_visuals.dart';
import 'package:rendezvous_community/src/features/chat/presentation/widgets/shared_post_card.dart';
import 'package:rendezvous_community/src/features/chat/presentation/widgets/stock_cards.dart';
import 'package:rendezvous_community/src/features/chat/presentation/widgets/swipe_to_reply.dart';
import 'package:rendezvous_community/src/features/config/domain/entities/client_config.dart';
import 'package:rendezvous_community/src/features/group/presentation/widgets/group_event_notice.dart';
import 'package:rendezvous_community/src/features/link_preview/presentation/widgets/link_preview_card.dart';
import 'package:rendezvous_community/src/features/media/presentation/widgets/attachment_grid.dart';
import 'package:rendezvous_community/src/features/media/presentation/widgets/document_attachments.dart';
import 'package:rendezvous_community/src/features/media/presentation/widgets/image_viewer.dart';
import 'package:rendezvous_community/src/features/media/presentation/widgets/video_attachments.dart';
import 'package:rendezvous_community/src/features/moderation/domain/entities/report.dart';
import 'package:rendezvous_community/src/features/moderation/presentation/widgets/moderation_actions.dart';
import 'package:rendezvous_community/src/features/support/presentation/widgets/support_message_parts.dart';
import 'package:rendezvous_community/src/shared/domain/entities/moderation_status.dart';
import 'package:rendezvous_community/src/shared/domain/entities/user.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/l10n.dart';
import 'package:rendezvous_community/src/shared/presentation/theme/community_style.dart';
import 'package:rendezvous_community/src/shared/presentation/theme/community_theme.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/community_avatar.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/community_divider.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/community_menu.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/community_sheet.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/feedback.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/moderation_notice.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/social_text.dart';

class MessageBubble extends StatefulWidget {
  const MessageBubble({
    super.key,
    required this.message,
    required this.mine,
    required this.receipt,
    required this.showSender,
    this.startsGroup = true,
    this.endsGroup = true,
    this.showAvatar = false,
  });

  final ChatMessage message;
  final bool mine;
  final ReceiptStatus? receipt;
  final bool showSender;
  final bool startsGroup;
  final bool endsGroup;
  final bool showAvatar;

  @override
  State<MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<MessageBubble> {
  final _bubble = GlobalKey();

  ChatMessage get message => widget.message;
  bool get mine => widget.mine;
  ReceiptStatus? get receipt => widget.receipt;
  bool get showSender => widget.showSender;
  bool get startsGroup => widget.startsGroup;
  bool get endsGroup => widget.endsGroup;
  bool get showAvatar => widget.showAvatar;

  Rect? _bubbleRect() {
    final box = (_bubble.currentContext ?? context).findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  @override
  Widget build(BuildContext context) {
    if (message.isGroupEvent) {
      return GroupEventNotice(message: message, meId: context.read<ChatRoomCubit>().state.me?.id);
    }
    final details = _details(context);
    final fallback = message.isSystem
        ? SupportSystemNotice(message: message)
        : _DefaultBubble(details: details, anchor: _bubble);
    final part = buildChatPart(CommunityChatBuilders.of(context).message, context, details, fallback);
    return message.isSystem ? part : SwipeToReply(onReply: details.onReply, mine: details.isMine, child: part);
  }

  CommunityMessageDetails _details(BuildContext context) {
    final cubit = context.read<ChatRoomCubit>();
    final m = message;
    final sender = m.sender;
    final support = m.senderRole != null;
    final sent = m.status == MessageStatus.sent && !m.isDeleted && !m.isSystem;
    final reacting =
        sent &&
        !support &&
        !m.isLocal &&
        cubit.state.supportsReactions &&
        context.communityFeature(CommunityFlags.messageReactions);
    final sharedPostId = m.sharedPostId;
    final room = cubit.state;
    final moderating = room.canModerate(m);
    VoidCallback moderate(RoomModerationAction action) =>
        () => runRoomModeration(context, cubit, m, action);
    late final CommunityMessageDetails details;
    details = CommunityMessageDetails(
      message: m,
      isMine: mine,
      receipt: receipt,
      showSender: showSender,
      startsGroup: startsGroup,
      endsGroup: endsGroup,
      showAvatar: showAvatar,
      timeLabel: context.communityL10n.clockTime(m.createdAt),
      onReply: sent ? () => cubit.setReplyTo(m) : null,
      onDelete: sent && mine && !support ? () => _delete(context, cubit) : null,
      onReport: sent && !mine && !support
          ? () => showReportDialog(context, target: ReportTarget.message, targetId: m.id)
          : null,
      onRetry: m.status == MessageStatus.failed ? () => cubit.retry(m) : null,
      onDiscard: m.isLocal && (m.status == MessageStatus.failed || m.status == MessageStatus.pending)
          ? () => cubit.discard(m)
          : null,
      onSenderTap: sender != null && !support && !mine ? () => CommunityNavigator.openUser(context, sender) : null,
      onShowActions: sent ? () => _showActions(context, details) : null,
      reactions: m.reactions,
      reactionChoices: reacting ? context.communityConfig.messageReactions : const [],
      onReact: reacting ? (emoji) => cubit.react(m, emoji) : null,
      onAppeal: mine && m.isHidden && context.communityFeatures != null
          ? () => showCommunityAppealDialog(context, targetType: AppealTargetType.message, targetId: m.id)
          : null,
      onOpenSharedPost: sharedPostId == null ? null : () => CommunityNavigator.openPost(context, sharedPostId),
      senderIsModerator: room.isModerator(m.senderId),
      senderMutedUntil: room.isRoomModerator ? room.memberMutedUntil(m.senderId) : null,
      onHide: moderating ? moderate(RoomModerationAction.hide) : null,
      onMuteSender: moderating ? moderate(RoomModerationAction.mute) : null,
      onEscalate: room.canEscalate(m) ? moderate(RoomModerationAction.escalate) : null,
      replyToName: _replyName(context, room),
      onReplyTap: _revealReply(context),
      onCopy: sent && (m.body?.trim().isNotEmpty ?? false) ? () => unawaited(_copy(context)) : null,
      onInfo: cubit.canShowInfo(m)
          ? () => unawaited(showCommunityMessageInfo(context, m, anchor: _bubbleRect()))
          : null,
      onEdit: room.canEdit(m) && context.communityConfig.canEdit(m.createdAt) ? () => cubit.startEditing(m) : null,
      editedLabel: m.editedAt != null && !m.isDeleted ? context.communityL10n.edited : null,
    );
    return details;
  }

  String? _replyName(BuildContext context, ChatRoomState room) {
    final id = message.replyToId;
    if (id == null) return null;
    final username = message.replyToSenderUsername;
    final target = room.messages.where((x) => x.id == id).firstOrNull;
    final sender =
        target?.sender ??
        (username == null
            ? null
            : room.members.values.map((m) => m.user).where((u) => u.username == username).firstOrNull);
    if ((target != null && room.isMine(target)) || (sender != null && sender.id == room.me?.id)) {
      return context.communityL10n.you;
    }
    if (sender != null) return sender.name;
    return username == null ? null : communityHandle(username);
  }

  VoidCallback? _revealReply(BuildContext context) {
    final id = message.replyToId;
    final jump = MessageJumpScope.maybeOf(context);
    if (id == null || jump == null) return null;
    return () => unawaited(jump.reveal(id));
  }

  Future<void> _copy(BuildContext context) async {
    final l10n = context.communityL10n;
    await Clipboard.setData(ClipboardData(text: message.body ?? ''));
    if (context.mounted) showCommunityMessage(context, l10n.messageCopied);
  }

  Future<void> _delete(BuildContext context, ChatRoomCubit cubit) async {
    if (await confirmCommunityAction(context, context.communityL10n.deleteMessageConfirm)) {
      await cubit.deleteMessage(message);
    }
  }

  Future<void> _showActions(BuildContext context, CommunityMessageDetails details) async {
    final l10n = context.communityL10n;
    final icons = CommunityStyle.of(context).icons;
    final onReact = details.onReact;
    final carry = carryCommunityBuilders(context);
    final mutedUntil = details.senderMutedUntil;
    final action = await showCommunitySheet<VoidCallback>(
      context,
      isScrollControlled: details.hasModeration,
      builder: (sheetContext) {
        CommunityMessageAction entry(VoidCallback handler, IconData icon, String label) =>
            CommunityMessageAction(icon: icon, label: label, onSelected: () => Navigator.pop(sheetContext, handler));
        final sheet = CommunityMessageActionsDetails(
          message: details,
          actions: [
            for (final (handler, icon, label) in [
              (details.onReply, icons.reply, l10n.replyToMessage),
              (details.onCopy, icons.copy, l10n.copyMessage),
              (details.onEdit, icons.edit, l10n.editAction),
              (details.onInfo, icons.info, l10n.messageInfo),
              (details.onDelete, icons.delete, l10n.delete),
              (details.onReport, icons.report, l10n.report),
            ])
              if (handler != null) entry(handler, icon, label),
          ],
          moderationActions: [
            for (final (handler, icon, label) in [
              (details.onHide, icons.hide, l10n.roomModHide),
              (details.onMuteSender, icons.mute, l10n.roomModMute),
              (details.onEscalate, icons.escalate, l10n.roomModEscalate),
            ])
              if (handler != null) entry(handler, icon, label),
          ],
          moderationLabel: details.hasModeration ? l10n.roomModeratorBadge : null,
          moderationNote: details.hasModeration && mutedUntil != null
              ? l10n.roomModMemberMuted(roomModerationTime(l10n, mutedUntil))
              : null,
          onReact: onReact == null ? null : (emoji) => Navigator.pop(sheetContext, () => onReact(emoji)),
        );
        return carry(
          Builder(
            builder: (context) => buildChatPart(
              CommunityChatBuilders.of(context).messageActions,
              context,
              sheet,
              _DefaultMessageActions(details: sheet),
            ),
          ),
        );
      },
    );
    if (context.mounted) action?.call();
  }
}

class _DefaultMessageActions extends StatelessWidget {
  const _DefaultMessageActions({required this.details});

  final CommunityMessageActionsDetails details;

  @override
  Widget build(BuildContext context) {
    final style = CommunityStyle.of(context);
    final spacing = style.spacing;
    final onReact = details.onReact;
    final moderationLabel = details.moderationLabel;
    final moderationNote = details.moderationNote;
    Widget tile(CommunityMessageAction action) => ListTile(
      leading: Icon(action.icon, color: style.textSecondary),
      title: Text(action.label, style: style.typography.body),
      onTap: action.onSelected,
    );
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (onReact != null)
              Padding(
                padding: EdgeInsets.fromLTRB(spacing.md, spacing.md, spacing.md, spacing.xs),
                child: ReactionPicker(
                  choices: details.message.reactionChoices,
                  selected: myReaction(details.message.reactions),
                  onSelected: onReact,
                ),
              ),
            for (final action in details.actions) tile(action),
            if (moderationLabel != null) ...[
              const CommunityDivider(),
              ListTile(
                dense: true,
                leading: Icon(Icons.shield_outlined, color: style.accent),
                title: Text(moderationLabel, style: style.typography.label.copyWith(color: style.accent)),
                subtitle: moderationNote == null ? null : Text(moderationNote, style: style.typography.meta),
              ),
              for (final action in details.moderationActions) tile(action),
            ],
          ],
        ),
      ),
    );
  }
}

const _bubbleRadius = Radius.circular(18);
const _joinRadius = Radius.circular(6);
const _tailRadius = Radius.circular(4);
const _reactionHeight = 24.0;
const _reactionOverlap = 8.0;
const _actionSize = 36.0;
const _imageMaxHeight = 320.0;
const _photoMetaRadius = 10.0;

final _linkThemes = Expando<(Color, ThemeData)>();

ThemeData _bubbleLinkTheme(ThemeData theme, CommunityTheme t, Color link) {
  final cached = _linkThemes[theme];
  if (cached != null && cached.$1 == link) return cached.$2;
  final next = theme.copyWith(
    extensions: [
      for (final e in theme.extensions.values)
        if (e is! CommunityTheme) e,
      t.copyWith(link: link),
    ],
  );
  _linkThemes[theme] = (link, next);
  return next;
}

class _DefaultBubble extends StatefulWidget {
  const _DefaultBubble({required this.details, this.anchor});

  final GlobalKey? anchor;

  final CommunityMessageDetails details;

  @override
  State<_DefaultBubble> createState() => _DefaultBubbleState();
}

class _DefaultBubbleState extends State<_DefaultBubble> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final d = widget.details;
    final m = d.message;
    final support = m.senderRole != null;
    final l10n = context.communityL10n;
    final theme = Theme.of(context);
    final style = CommunityStyle.of(context);
    final spacing = style.spacing;
    final t = CommunityTheme.of(context);
    final bg = d.isMine ? t.myBubble : t.otherBubble;
    final fg = d.isMine ? t.onMyBubble : t.onOtherBubble;
    final line = chatReadableOn(t.link, bg) ? t.link : fg;
    final metaColor = fg.withValues(alpha: 0.82);
    final meta = style.typography.meta.copyWith(fontSize: 11, height: 1.2, color: metaColor);
    final body = style.typography.body.copyWith(color: fg, height: 1.4);
    final width = MediaQuery.sizeOf(context).width * 0.72;
    final maxWidth = width > 520 ? 520.0 : width;
    final senderColor = m.sender == null ? line : chatSenderColor(m.senderId ?? '', bg, fallback: line);
    final senderStyle = style.typography.label.copyWith(color: senderColor, fontWeight: FontWeight.w700);
    final top = d.startsGroup ? _bubbleRadius : _joinRadius;
    final bottom = d.endsGroup ? _tailRadius : _joinRadius;
    final images = [
      for (final a in m.attachments)
        if (a.isImage) a,
    ];
    final videos = [
      for (final a in m.attachments)
        if (a.isVideo) a,
    ];
    final documents = [
      for (final a in m.attachments)
        if (a.isDocument) a,
    ];
    final text = m.body ?? '';
    final extras = !m.isDeleted && (m.kind == MessageKind.quickReply || m.kind == MessageKind.helpLink);
    final mediaOnly =
        !m.isDeleted &&
        images.isNotEmpty &&
        documents.isEmpty &&
        videos.isEmpty &&
        text.isEmpty &&
        m.sharedPostId == null &&
        m.stockCodes.isEmpty &&
        m.replyToId == null &&
        !(d.showSender && m.sender != null) &&
        !extras;
    final hasImages = !m.isDeleted && images.isNotEmpty;

    Widget metaRowOf(Color color, TextStyle textStyle, {Color? readColor}) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (d.edited) Text('${d.editedLabel ?? l10n.edited} ', style: textStyle),
        Text(d.timeLabel, style: textStyle),
        if (d.isMine) ...[
          SizedBox(width: spacing.xxs + 1),
          ReceiptIcon(receipt: d.receipt, sendStatus: m.status, color: color, size: 15, readColor: readColor),
        ],
      ],
    );
    final metaRow = metaRowOf(metaColor, meta, readColor: chatReadableOn(t.readReceipt, bg, minimum: 3) ? null : fg);

    Widget? message;
    if (m.isDeleted) {
      message = Text(
        l10n.messageDeleted,
        style: body.copyWith(fontStyle: FontStyle.italic, color: fg.withValues(alpha: 0.8)),
      );
    } else if (text.isNotEmpty) {
      final roomType = context.read<ChatRoomCubit>().state.room?.type;
      final social = SocialText(
        text,
        style: body,
        source: support ? 'support' : 'chat',
        hashtags: !support,
        cashtags: !support && roomType == RoomType.stock,
        mentions: !support && (roomType == RoomType.stock || roomType == RoomType.group),
      );
      message = line == t.link ? social : Theme(data: _bubbleLinkTheme(theme, t, line), child: social);
    }

    final sender = m.sender;
    final header = <Widget>[
      if (d.showSender && sender != null)
        Padding(
          padding: EdgeInsets.only(bottom: spacing.xxs),
          child: m.isOfficial
              ? OfficialSenderLabel(sender: sender, color: line)
              : d.senderIsModerator
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: GestureDetector(
                        onTap: d.onSenderTap,
                        child: Text(sender.name, style: senderStyle, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                    SizedBox(width: spacing.xs),
                    RoomModeratorBadge(color: senderColor),
                  ],
                )
              : GestureDetector(
                  onTap: d.onSenderTap,
                  child: Text(sender.name, style: senderStyle),
                ),
        ),
      if (m.replyToId != null)
        Padding(
          padding: EdgeInsets.only(top: spacing.xxs, bottom: spacing.xs + spacing.xxs),
          child: Material(
            color: fg.withValues(alpha: d.isMine ? 0.14 : 0.06),
            borderRadius: style.radii.controlRadius,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: d.onReplyTap,
              child: Container(
                padding: EdgeInsets.fromLTRB(
                  spacing.sm + spacing.xxs,
                  spacing.xs + spacing.xxs,
                  spacing.md,
                  spacing.xs + 2,
                ),
                decoration: BoxDecoration(
                  border: Border(left: BorderSide(color: line, width: 4)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (d.replyToName != null)
                      Text(
                        d.replyToName!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: style.typography.label.copyWith(color: line, fontWeight: FontWeight.w700),
                      ),
                    Text(
                      m.replyToBody ?? l10n.messageDeleted,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: style.typography.meta.copyWith(color: fg.withValues(alpha: 0.85)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
    ];
    final imageGrid = !hasImages
        ? null
        : CommunityImagePersistence(
            persist: false,
            child: Builder(
              builder: (context) => AttachmentGrid(
                attachments: images,
                maxHeight: _imageMaxHeight,
                edgeToEdge: true,
                onOpen: (index) => unawaited(
                  showCommunityImageViewer(
                    context,
                    images: images,
                    initialIndex: index,
                    sender: m.sender,
                    sentAt: m.createdAt,
                    onReply: d.onReply,
                    reactionChoices: d.reactionChoices,
                    onReact: d.onReact,
                  ),
                ),
              ),
            ),
          );
    final content = <Widget>[
      if (imageGrid == null) ...header,
      if (!m.isDeleted) ...[
        if (videos.isNotEmpty) VideoAttachments(attachments: videos, color: fg),
        if (documents.isNotEmpty) DocumentAttachments(attachments: documents, color: fg),
        if (m.sharedPostId != null)
          SharedPostCard(postId: m.sharedPostId!, sharedPost: m.sharedPost, color: fg, onOpen: d.onOpenSharedPost),
        if (m.stockCodes.isNotEmpty) StockCards(codes: m.stockCodes, isMine: d.isMine),
        if (!support && text.isNotEmpty)
          LinkPreviewCard(
            text: text,
            margin: EdgeInsets.only(bottom: spacing.xs + spacing.xxs),
          ),
      ],
    ];

    final inline = message != null && !extras;
    if (inline) {
      content.add(
        Wrap(
          alignment: WrapAlignment.end,
          crossAxisAlignment: WrapCrossAlignment.end,
          spacing: spacing.sm,
          children: [
            message,
            Padding(
              padding: EdgeInsets.only(top: spacing.xxs),
              child: metaRow,
            ),
          ],
        ),
      );
    } else {
      if (message != null) content.add(message);
      if (extras) content.add(SupportMessageExtras(message: m, color: fg, mine: d.isMine));
    }

    final reactionsDefault = CommunityChatBuilders.of(context).reactions == null;
    final overlayReactions = d.reactions.isNotEmpty && reactionsDefault;
    final minWidth = overlayReactions ? d.reactions.length * 52.0 + spacing.xl : 0.0;

    final flagged = m.moderationStatus != null && m.moderationStatus != ModerationStatus.visible;
    final moderation = d.isMine && !m.isDeleted && flagged
        ? ModerationNotice(status: m.moderationStatus, compact: true, color: fg, onAppeal: d.onAppeal)
        : null;
    final bodyPadding = EdgeInsets.fromLTRB(spacing.md, spacing.sm, spacing.md, spacing.xs + spacing.xxs);
    final bodyColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: content),
        if (!inline)
          Padding(
            padding: EdgeInsets.only(top: spacing.xxs),
            child: metaRow,
          ),
        ?moderation,
      ],
    );
    final Widget inner;
    if (imageGrid == null) {
      inner = Padding(padding: bodyPadding, child: bodyColumn);
    } else {
      const onPhoto = Colors.white;
      final photoMeta = style.typography.meta.copyWith(fontSize: 11, height: 1.2, color: onPhoto);
      inner = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (header.isNotEmpty)
            Padding(
              padding: EdgeInsets.fromLTRB(spacing.md, spacing.sm, spacing.md, spacing.xs),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: header,
              ),
            ),
          if (mediaOnly)
            Stack(
              children: [
                imageGrid,
                Positioned(
                  right: spacing.sm,
                  bottom: spacing.sm,
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(_photoMetaRadius),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: spacing.xs + spacing.xxs, vertical: spacing.xxs),
                        child: metaRowOf(onPhoto, photoMeta),
                      ),
                    ),
                  ),
                ),
              ],
            )
          else
            imageGrid,
          if (!mediaOnly)
            Padding(padding: bodyPadding, child: bodyColumn)
          else if (moderation != null)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.md, vertical: spacing.xs),
              child: moderation,
            ),
        ],
      );
    }

    final bubble = Container(
      key: ValueKey('chat-bubble-${m.id}'),
      constraints: BoxConstraints(maxWidth: maxWidth, minWidth: minWidth > maxWidth ? maxWidth : minWidth),
      clipBehavior: imageGrid == null ? Clip.none : Clip.antiAlias,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.only(
          topLeft: d.isMine ? _bubbleRadius : top,
          topRight: d.isMine ? top : _bubbleRadius,
          bottomLeft: d.isMine ? _bubbleRadius : bottom,
          bottomRight: d.isMine ? bottom : _bubbleRadius,
        ),
      ),
      child: inner,
    );

    final reactionInset = _reactionHeight - _reactionOverlap;
    final Widget decorated;
    if (overlayReactions) {
      decorated = Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: reactionInset),
            child: bubble,
          ),
          Positioned(
            bottom: 0,
            left: d.isMine ? null : spacing.md,
            right: d.isMine ? spacing.md : null,
            child: ReactionChips(reactions: d.reactions, onReact: d.onReact, isMine: d.isMine),
          ),
        ],
      );
    } else if (d.reactions.isNotEmpty) {
      decorated = Column(
        crossAxisAlignment: d.isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          bubble,
          Padding(
            padding: EdgeInsets.only(top: spacing.xs),
            child: ReactionChips(reactions: d.reactions, onReact: d.onReact, isMine: d.isMine),
          ),
        ],
      );
    } else {
      decorated = bubble;
    }

    const actionSize = BoxConstraints.tightFor(width: _actionSize, height: _actionSize);
    final icons = style.icons;
    final menu = [
      for (final (handler, icon, label, danger) in [
        (d.onReply, icons.reply, l10n.replyToMessage, false),
        (d.onCopy, icons.copy, l10n.copyMessage, false),
        (d.onEdit, icons.edit, l10n.editAction, false),
        (d.onInfo, icons.info, l10n.messageInfo, false),
        (d.onReport, icons.report, l10n.report, false),
        (d.onDelete, icons.delete, l10n.delete, true),
      ])
        if (handler != null) (handler, icon, label, danger),
    ];
    final hasActions = menu.isNotEmpty || d.onReact != null;
    final actions = SizedBox(
      width: _actionSize * 3,
      child: !hasActions
          ? null
          : Visibility(
              visible: _hovered,
              maintainSize: true,
              maintainAnimation: true,
              maintainState: true,
              child: Row(
                mainAxisAlignment: d.isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
                children: [
                  if (d.onReact != null)
                    CommunityPopupMenuButton<String>(
                      tooltip: l10n.reactionAdd,
                      iconSize: 18,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      style: IconButton.styleFrom(
                        minimumSize: const Size.square(_actionSize),
                        fixedSize: const Size.square(_actionSize),
                      ),
                      iconColor: style.textSecondary,
                      icon: Icon(icons.react),
                      onSelected: d.onReact,
                      itemBuilder: (_) => [
                        _ReactionMenuEntry(choices: d.reactionChoices, selected: myReaction(d.reactions)),
                      ],
                    ),
                  if (d.onReply != null)
                    IconButton(
                      tooltip: l10n.replyToMessage,
                      constraints: actionSize,
                      padding: EdgeInsets.zero,
                      iconSize: 18,
                      color: style.textSecondary,
                      onPressed: d.onReply,
                      icon: Icon(icons.reply),
                    ),
                  if (menu.isNotEmpty)
                    CommunityPopupMenuButton<VoidCallback>(
                      tooltip: l10n.moreActions,
                      iconSize: 18,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 180),
                      style: IconButton.styleFrom(
                        minimumSize: const Size.square(_actionSize),
                        fixedSize: const Size.square(_actionSize),
                      ),
                      iconColor: style.textSecondary,
                      icon: Icon(icons.moreVertical),
                      onSelected: (handler) => handler(),
                      itemBuilder: (menuContext) => [
                        for (final (handler, icon, label, danger) in menu)
                          communityMenuItem<VoidCallback>(
                            menuContext,
                            value: handler,
                            icon: icon,
                            label: label,
                            danger: danger,
                          ),
                      ],
                    ),
                ],
              ),
            ),
    );

    final avatarSize = style.avatarSizes.small;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Padding(
        padding: EdgeInsets.only(top: d.startsGroup ? spacing.sm + spacing.xxs : spacing.xxs),
        child: Row(
          mainAxisAlignment: d.isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (d.isMine) actions,
            if (d.showAvatar && !d.isMine) ...[
              Padding(
                padding: EdgeInsets.only(bottom: overlayReactions ? reactionInset : 0),
                child: SizedBox.square(
                  dimension: avatarSize,
                  child: d.endsGroup ? CommunityAvatar(user: sender, radius: avatarSize / 2) : null,
                ),
              ),
              SizedBox(width: spacing.sm),
            ],
            Flexible(
              child: GestureDetector(
                onTap: d.onRetry,
                onLongPress: d.onShowActions,
                child: Column(
                  crossAxisAlignment: d.isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    KeyedSubtree(key: widget.anchor, child: decorated),
                    if (m.status == MessageStatus.pending || m.status == MessageStatus.failed)
                      MessageDeliveryNotice(details: d),
                  ],
                ),
              ),
            ),
            if (!d.isMine) actions,
          ],
        ),
      ),
    );
  }
}

class MessageDeliveryNotice extends StatelessWidget {
  const MessageDeliveryNotice({super.key, required this.details});

  final CommunityMessageDetails details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.communityL10n;
    final message = details.message;
    final failed = message.status == MessageStatus.failed;
    final error = message.sendError;
    final notice = CommunityDeliveryNoticeDetails(
      message: message,
      isMine: details.isMine,
      failed: failed,
      label: failed ? l10n.messageFailed : l10n.messagePending,
      errorLabel: failed && error != null ? l10n.errorMessage(error) : null,
      onRetry: details.onRetry,
      onDiscard: details.onDiscard,
    );
    return buildChatPart(
      CommunityChatBuilders.of(context).deliveryNotice,
      context,
      notice,
      _DefaultDeliveryNotice(details: notice),
    );
  }
}

class _DefaultDeliveryNotice extends StatelessWidget {
  const _DefaultDeliveryNotice({required this.details});

  final CommunityDeliveryNoticeDetails details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.communityL10n;
    final style = CommunityStyle.of(context);
    final spacing = style.spacing;
    final error = Theme.of(context).colorScheme.error;
    final text = style.typography.meta.copyWith(fontSize: 12, color: details.failed ? error : style.textSecondary);
    final errorLabel = details.errorLabel;
    final buttonStyle = TextButton.styleFrom(
      foregroundColor: style.accent,
      textStyle: style.typography.label,
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.symmetric(horizontal: spacing.sm),
      minimumSize: const Size(0, 32),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
    return Padding(
      padding: EdgeInsets.only(top: spacing.xxs),
      child: Column(
        crossAxisAlignment: details.isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                details.failed ? Icons.error_outline : Icons.cloud_upload_outlined,
                size: 14,
                color: details.failed ? error : style.textSecondary,
              ),
              SizedBox(width: spacing.xs),
              Text(details.label, style: text),
            ],
          ),
          if (errorLabel != null) Text(errorLabel, style: text),
          if (details.onRetry != null || details.onDiscard != null)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (details.onRetry != null)
                  TextButton(style: buttonStyle, onPressed: details.onRetry, child: Text(l10n.retry)),
                if (details.onDiscard != null)
                  TextButton(
                    style: buttonStyle.copyWith(foregroundColor: WidgetStatePropertyAll(style.textSecondary)),
                    onPressed: details.onDiscard,
                    child: Text(l10n.delete),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class ReactionPicker extends StatelessWidget {
  const ReactionPicker({super.key, required this.choices, required this.onSelected, this.selected});

  final List<String> choices;
  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final details = CommunityReactionPickerDetails(choices: choices, selected: selected, onSelected: onSelected);
    return buildChatPart(
      CommunityChatBuilders.of(context).reactionPicker,
      context,
      details,
      _DefaultReactionPicker(details: details),
    );
  }
}

class _ReactionMenuEntry extends PopupMenuEntry<String> {
  const _ReactionMenuEntry({required this.choices, this.selected});

  final List<String> choices;
  final String? selected;

  @override
  double get height => _reactionCellSize;

  @override
  bool represents(String? value) => false;

  @override
  State<_ReactionMenuEntry> createState() => _ReactionMenuEntryState();
}

class _ReactionMenuEntryState extends State<_ReactionMenuEntry> {
  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: CommunityStyle.of(context).spacing.sm),
    child: ReactionPicker(
      choices: widget.choices,
      selected: widget.selected,
      onSelected: (emoji) => Navigator.pop(context, emoji),
    ),
  );
}

const _reactionCellSize = 36.0;

class _DefaultReactionPicker extends StatelessWidget {
  const _DefaultReactionPicker({required this.details});

  final CommunityReactionPickerDetails details;

  @override
  Widget build(BuildContext context) {
    final style = CommunityStyle.of(context);
    return Wrap(
      spacing: style.spacing.xxs,
      alignment: WrapAlignment.center,
      children: [
        for (final emoji in details.choices)
          Semantics(
            button: true,
            selected: emoji == details.selected,
            child: InkResponse(
              radius: _reactionCellSize / 2,
              onTap: () => details.onSelected(emoji),
              child: SizedBox.square(
                dimension: _reactionCellSize,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: emoji == details.selected ? style.accentMuted : null,
                    border: emoji == details.selected
                        ? Border.all(color: style.accent.withValues(alpha: 0.4), width: style.borderWidth)
                        : null,
                  ),
                  child: Center(
                    child: Text(emoji, style: TextStyle(fontSize: 20, height: 1, color: style.textPrimary)),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class ReactionChips extends StatelessWidget {
  const ReactionChips({super.key, required this.reactions, this.onReact, this.isMine = false});

  final List<MessageReaction> reactions;
  final ValueChanged<String>? onReact;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final details = CommunityReactionsDetails(reactions: reactions, isMine: isMine, onReact: onReact);
    return buildChatPart(
      CommunityChatBuilders.of(context).reactions,
      context,
      details,
      _DefaultReactionChips(details: details),
    );
  }
}

class _DefaultReactionChips extends StatelessWidget {
  const _DefaultReactionChips({required this.details});

  final CommunityReactionsDetails details;

  @override
  Widget build(BuildContext context) {
    final style = CommunityStyle.of(context);
    final spacing = style.spacing;
    final onReact = details.onReact;
    final label = style.typography.label.copyWith(fontSize: 12, height: 1.2);
    return Wrap(
      spacing: spacing.xs,
      runSpacing: spacing.xs,
      children: [
        for (final r in details.reactions)
          Material(
            color: r.mine ? style.accentMuted : style.surface,
            shape: StadiumBorder(
              side: BorderSide(
                color: r.mine ? style.accent.withValues(alpha: 0.5) : style.border,
                width: style.borderWidth,
              ),
            ),
            child: InkWell(
              customBorder: const StadiumBorder(),
              onTap: onReact == null ? null : () => onReact(r.emoji),
              child: SizedBox(
                height: _reactionHeight,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: spacing.sm),
                  child: Center(
                    widthFactor: 1,
                    child: Text(
                      '${r.emoji} ${r.count}',
                      style: label.copyWith(color: r.mine ? style.accent : style.textPrimary),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
