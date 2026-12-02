import 'package:file_selector/file_selector.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/src/app/community_official_scope.dart';
import 'package:rendezvous_community/src/app/community_scope.dart';
import 'package:rendezvous_community/src/core/media/image_mime.dart';
import 'package:rendezvous_community/src/features/feed/domain/entities/post.dart';
import 'package:rendezvous_community/src/features/feed/presentation/post_open_mode.dart';
import 'package:rendezvous_community/src/features/feed/presentation/widgets/community_feed_list.dart';
import 'package:rendezvous_community/src/features/feed/presentation/widgets/editorial_section.dart';
import 'package:rendezvous_community/src/features/feed/presentation/widgets/post_skeletons.dart';
import 'package:rendezvous_community/src/features/moderation/domain/entities/report.dart';
import 'package:rendezvous_community/src/features/moderation/presentation/widgets/moderation_actions.dart';
import 'package:rendezvous_community/src/features/post_links/presentation/post_link_actions.dart';
import 'package:rendezvous_community/src/features/post_links/presentation/profile_link_actions.dart';
import 'package:rendezvous_community/src/features/profile/domain/entities/user_profile.dart';
import 'package:rendezvous_community/src/features/profile/domain/repositories/profile_repository.dart';
import 'package:rendezvous_community/src/features/profile/presentation/builders/community_profile_builders.dart';
import 'package:rendezvous_community/src/features/profile/presentation/builders/community_profile_details.dart';
import 'package:rendezvous_community/src/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:rendezvous_community/src/features/trade_share/presentation/widgets/community_trade_share_profile_bar.dart';
import 'package:rendezvous_community/src/shared/presentation/builders/community_part_builder.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/l10n.dart';
import 'package:rendezvous_community/src/shared/presentation/load_status.dart';
import 'package:rendezvous_community/src/shared/presentation/theme/community_style.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/community_actions.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/community_avatar.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/community_menu.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/community_user_name.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/feedback.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/social_text.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/state_views.dart';

class CommunityUserProfile extends StatelessWidget {
  const CommunityUserProfile({
    super.key,
    this.userId,
    this.username,
    this.builders,
    this.postOpenMode = CommunityPostOpenMode.navigate,
  }) : assert(userId != null || username != null, 'Either userId or username is required');

  final String? userId;
  final String? username;
  final CommunityProfileBuilders? builders;
  final CommunityPostOpenMode postOpenMode;

  @override
  Widget build(BuildContext context) {
    final deps = CommunityScope.of(context);
    return withProfileBuilders(
      context,
      builders,
      BlocProvider(
        create: (_) =>
            ProfileCubit(profiles: deps.profiles, chat: deps.chat, userId: userId, username: username)..load(),
        child: BlocConsumer<ProfileCubit, ProfileState>(
          listenWhen: (a, b) => a.actionErrorId != b.actionErrorId,
          listener: (context, state) => showCommunityError(context, state.actionError!),
          buildWhen: (a, b) =>
              a.status != b.status ||
              a.profile?.user.id != b.profile?.user.id ||
              a.profile?.isBlocked != b.profile?.isBlocked,
          builder: (context, state) {
            final l10n = context.communityL10n;
            switch (state.status) {
              case LoadStatus.initial || LoadStatus.loading:
                return CommunitySkeleton(itemCount: 3, itemBuilder: (_) => const PostCardSkeleton());
              case LoadStatus.failure:
                return CommunityErrorView(error: state.error!, onRetry: context.read<ProfileCubit>().load);
              case LoadStatus.ready:
                final profile = state.profile;
                if (profile == null) {
                  return CommunityEmptyView(message: l10n.profileNotFound, icon: Icons.person_off_outlined);
                }
                if (profile.isBlocked) return const _ProfileHeader();
                return CommunityFeedList(
                  scope: FeedScope.user(profile.user.id),
                  postOpenMode: postOpenMode,
                  emptyMessage: l10n.userFeedEmpty,
                  header: const _ProfileHeader(),
                );
            }
          },
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  static final _none = ValueNotifier<Set<String>>(const <String>{});

  @override
  Widget build(BuildContext context) {
    final accounts = CommunityOfficialScope.maybeOf(context)?..ensureLoaded();
    return ValueListenableBuilder<Set<String>>(
      valueListenable: accounts ?? _none,
      builder: (context, _, _) => _header(context),
    );
  }

  Widget _header(BuildContext context) {
    final l10n = context.communityL10n;
    final contact = CommunityScope.of(context).callbacks.onOfficialContact;
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final cubit = context.read<ProfileCubit>();
        final profile = state.profile!;
        final user = profile.user;
        final official = CommunityOfficialScope.isOfficial(context, user);
        final parts = CommunityProfileBuilders.of(context);
        final canOpenLists =
            !profile.isBlocked && user.id.isNotEmpty && CommunityScope.of(context).profiles is FollowListRepository;
        final links = profile.isBlocked || user.id.isEmpty ? null : communityProfileLinks(context);
        final details = CommunityProfileDetails(
          profile: profile,
          busy: state.busy,
          followersLabel: l10n.followers(profile.followerCount),
          followingLabel: l10n.followingCount(profile.followingCount),
          postsLabel: l10n.postsCount(profile.postCount),
          onToggleFollow: profile.isMe || profile.isBlocked ? null : cubit.toggleFollow,
          isOfficial: official,
          onOfficialContact: official && !profile.isMe && contact != null ? () => contact(context, user) : null,
          onMessage: profile.isMe || profile.isBlocked || official
              ? null
              : () async {
                  final roomId = await cubit.openDirectRoom();
                  if (roomId != null && context.mounted) CommunityNavigator.openRoom(context, roomId);
                },
          onEdit: profile.isMe && !state.busy ? () => _editProfile(context, profile) : null,
          onReport: profile.isMe ? null : () => showReportDialog(context, target: ReportTarget.user, targetId: user.id),
          onBlock: profile.isMe || profile.isBlocked
              ? null
              : () async {
                  if (await blockUserWithConfirm(context, user)) await cubit.load();
                },
          onUnblock: profile.isMe || !profile.isBlocked ? null : cubit.unblock,
          onOpenFollowers: canOpenLists
              ? () => CommunityNavigator.openFollowList(
                  context,
                  user,
                  FollowListKind.followers,
                  kinds: official ? const [FollowListKind.followers] : FollowListKind.values,
                )
              : null,
          onOpenFollowing: canOpenLists && !official
              ? () => CommunityNavigator.openFollowList(context, user, FollowListKind.following)
              : null,
          onCopyLink: links == null ? null : () => copyCommunityProfileLink(context, links, user.id),
          onShareLink: links == null || !communityCanShareToApps
              ? null
              : () => shareCommunityProfileLink(context, links, user.id),
        );
        return buildCommunityPart(parts.header, context, details, _defaultHeader(context, details, parts));
      },
    );
  }

  Widget _defaultHeader(BuildContext context, CommunityProfileDetails details, CommunityProfileBuilders parts) {
    final l10n = context.communityL10n;
    final style = CommunityStyle.of(context);
    final spacing = style.spacing;
    final profile = details.profile;
    final user = profile.user;
    final bio = profile.bio;
    final follow = profile.isFollowing
        ? OutlinedButton(
            style: style.secondaryButtonStyle(),
            onPressed: details.onToggleFollow,
            child: Text(l10n.followingLabel),
          )
        : FilledButton(style: style.primaryButtonStyle(), onPressed: details.onToggleFollow, child: Text(l10n.follow));
    final contact = details.onOfficialContact;
    final Widget? message = details.isOfficial
        ? contact == null
              ? null
              : OutlinedButton.icon(
                  style: style.secondaryButtonStyle(),
                  onPressed: contact,
                  icon: const Icon(Icons.support_agent_outlined, size: 18),
                  label: Text(l10n.officialContact),
                )
        : OutlinedButton.icon(
            style: style.secondaryButtonStyle(),
            onPressed: details.onMessage,
            icon: const Icon(Icons.chat_bubble_outline, size: 18),
            label: Text(l10n.sendMessage),
          );
    return EditorialSection(
      padding: EdgeInsets.fromLTRB(spacing.lg, spacing.lg, spacing.lg, spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CommunityAvatar(user: user, radius: style.avatarSizes.profile / 2),
              SizedBox(width: spacing.lg),
              Expanded(child: buildCommunityPart(parts.stats, context, details, _ProfileStats(details: details))),
            ],
          ),
          SizedBox(height: spacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommunityUserName(
                      user: user,
                      showUsername: false,
                      style: style.typography.title.copyWith(fontSize: 17),
                    ),
                    SizedBox(height: spacing.xxs),
                    Wrap(
                      spacing: spacing.sm,
                      runSpacing: spacing.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(user.handle, style: style.typography.meta),
                        if (profile.followsMe)
                          DecoratedBox(
                            decoration: BoxDecoration(color: style.pill, borderRadius: style.radii.badgeRadius),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: spacing.xs + spacing.xxs,
                                vertical: spacing.xxs,
                              ),
                              child: Text(
                                l10n.followsYou,
                                style: style.typography.badge.copyWith(color: style.textSecondary),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              if (details.hasMenu) buildCommunityPart(parts.menu, context, details, _ProfileMenu(details: details)),
            ],
          ),
          if (bio != null && bio.isNotEmpty) ...[
            SizedBox(height: spacing.sm),
            SocialText(bio, style: style.typography.body.copyWith(height: 1.45)),
          ],
          SizedBox(height: spacing.lg),
          if (profile.isMe)
            OutlinedButton.icon(
              style: style.secondaryButtonStyle(),
              onPressed: details.onEdit,
              icon: Icon(style.icons.edit, size: 18),
              label: Text(l10n.editProfile),
            )
          else if (!profile.isBlocked)
            Row(
              children: [
                Expanded(child: buildCommunityPart(parts.followButton, context, details, follow)),
                if (message != null) ...[
                  SizedBox(width: spacing.sm),
                  Expanded(child: buildCommunityPart(parts.messageButton, context, details, message)),
                ],
              ],
            ),
          if (!profile.isMe && !profile.isBlocked && !details.isOfficial)
            CommunityTradeShareProfileBar(user: user, following: profile.isFollowing),
        ],
      ),
    );
  }

  Future<void> _editProfile(BuildContext context, UserProfile profile) async {
    final cubit = context.read<ProfileCubit>();
    final l10n = context.communityL10n;
    final name = TextEditingController(text: profile.user.displayName ?? '');
    final bio = TextEditingController(text: profile.bio ?? '');
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.editProfile),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton.icon(
                onPressed: () async {
                  final group = XTypeGroup(
                    label: l10n.attachmentGroupImages,
                    extensions: const ['jpg', 'jpeg', 'png', 'webp'],
                  );
                  final file = await openFile(acceptedTypeGroups: [group]);
                  if (file == null) return;
                  await cubit.changeAvatar(await file.readAsBytes(), mimeFromName(file.name, file.mimeType));
                },
                icon: const Icon(Icons.photo_camera_outlined),
                label: Text(l10n.changeAvatar),
              ),
              TextField(
                controller: name,
                maxLength: 60,
                decoration: InputDecoration(labelText: l10n.displayName),
              ),
              TextField(
                controller: bio,
                maxLength: 300,
                maxLines: 3,
                decoration: InputDecoration(labelText: l10n.bio),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(l10n.cancel)),
          FilledButton(
            onPressed: () async {
              final ok = await cubit.saveProfile(displayName: name.text.trim(), bio: bio.text.trim());
              if (ok && dialogContext.mounted) Navigator.pop(dialogContext);
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    name.dispose();
    bio.dispose();
  }
}

class _ProfileMenu extends StatelessWidget {
  const _ProfileMenu({required this.details});

  final CommunityProfileDetails details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.communityL10n;
    final style = CommunityStyle.of(context);
    final blocked = details.profile.isBlocked;
    return CommunityPopupMenuButton<String>(
      icon: Icon(style.icons.more, color: style.textSecondary),
      onSelected: (action) => switch (action) {
        'copy_link' => details.onCopyLink?.call(),
        'share_link' => details.onShareLink?.call(),
        'report' => details.onReport?.call(),
        'block' => details.onBlock?.call(),
        'unblock' => details.onUnblock?.call(),
        _ => null,
      },
      itemBuilder: (menuContext) => [
        if (details.onCopyLink != null)
          communityMenuItem(menuContext, value: 'copy_link', icon: Icons.link, label: l10n.profileLinkCopy),
        if (details.onShareLink != null)
          communityMenuItem(menuContext, value: 'share_link', icon: Icons.share_outlined, label: l10n.profileLinkShare),
        if (!details.isMe) ...[
          communityMenuItem(menuContext, value: 'report', icon: style.icons.report, label: l10n.report),
          if (blocked)
            communityMenuItem(menuContext, value: 'unblock', icon: style.icons.unblock, label: l10n.unblock)
          else
            communityMenuItem(menuContext, value: 'block', icon: style.icons.block, label: l10n.block, danger: true),
        ],
      ],
    );
  }
}

class _ProfileStats extends StatelessWidget {
  const _ProfileStats({required this.details});

  final CommunityProfileDetails details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.communityL10n;
    final profile = details.profile;
    return Row(
      children: [
        _ProfileStat(count: profile.postCount, label: l10n.profileStatPosts, semanticLabel: details.postsLabel),
        _ProfileStat(
          count: profile.followerCount,
          label: l10n.profileStatFollowers,
          semanticLabel: details.followersLabel,
          onTap: details.onOpenFollowers,
        ),
        if (!details.isOfficial)
          _ProfileStat(
            count: profile.followingCount,
            label: l10n.followingLabel,
            semanticLabel: details.followingLabel,
            onTap: details.onOpenFollowing,
          ),
      ],
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.count, required this.label, required this.semanticLabel, this.onTap});

  final int count;
  final String label;
  final String semanticLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final style = CommunityStyle.of(context);
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          communityCountText(context, count),
          maxLines: 1,
          style: style.typography.title.copyWith(fontSize: 18, height: 1.2),
        ),
        SizedBox(height: style.spacing.xxs),
        Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: style.typography.meta),
      ],
    );
    final tap = onTap;
    return Expanded(
      child: Semantics(
        container: true,
        button: tap != null,
        label: semanticLabel,
        onTap: tap,
        child: ExcludeSemantics(
          child: tap == null
              ? content
              : InkWell(
                  onTap: tap,
                  borderRadius: style.radii.badgeRadius,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: style.spacing.xxs),
                    child: content,
                  ),
                ),
        ),
      ),
    );
  }
}
