import 'package:flutter/widgets.dart';
import 'package:rendezvous_community/src/app/community_feature_scope.dart';
import 'package:rendezvous_community/src/app/community_host.dart';
import 'package:rendezvous_community/src/app/community_scope.dart';
import 'package:rendezvous_community/src/features/config/domain/entities/client_config.dart';
import 'package:rendezvous_community/src/features/post_links/domain/post_link.dart';
import 'package:rendezvous_community/src/features/post_links/domain/profile_link.dart';
import 'package:rendezvous_community/src/features/post_links/presentation/post_link_actions.dart';
import 'package:rendezvous_community/src/shared/domain/entities/user.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/l10n.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/feedback.dart';

ProfileLinkRepository? _repository(BuildContext context) => switch (context.communityFeatures?.chatExtras) {
  final ProfileLinkRepository repository => repository,
  _ => null,
};

ProfileLinkRepository? communityProfileLinks(BuildContext context) =>
    context.communityFeature(CommunityFlags.postLinks) ? _repository(context) : null;

Future<bool> copyCommunityProfileLink(BuildContext context, ProfileLinkRepository links, String? userId) =>
    copyCommunityLink(context, () async => (await links.profileLink(userId)).url);

Future<bool> shareCommunityProfileLink(BuildContext context, ProfileLinkRepository links, String? userId) =>
    shareCommunityLink(context, () async => (await links.profileLink(userId)).url);

Future<UserSummary?> resolveCommunityProfileLink(BuildContext context, Uri uri) async {
  final handle = communityProfileLinkHandle(uri, host: context.communityHost);
  final links = handle == null ? null : _repository(context);
  if (handle == null || links == null) return null;
  try {
    final id = await links.resolveProfileLink(handle);
    return id == null ? null : UserSummary(id: id, username: handle.toLowerCase());
  } catch (_) {
    return null;
  }
}

Future<bool> openCommunityProfileLink(BuildContext context, Uri uri) async {
  final handle = communityProfileLinkHandle(uri, host: context.communityHost);
  final links = handle == null ? null : _repository(context);
  if (handle == null || links == null) return false;
  try {
    final id = await links.resolveProfileLink(handle);
    if (!context.mounted) return true;
    if (id == null) {
      showCommunityMessage(context, context.communityL10n.profileLinkUnavailable);
    } else {
      CommunityNavigator.openUser(context, UserSummary(id: id, username: handle.toLowerCase()));
    }
  } catch (error) {
    if (context.mounted) showCommunityError(context, error);
  }
  return true;
}

Future<bool> openCommunityShareLink(BuildContext context, Uri uri) =>
    communityPostLinkCode(uri, host: context.communityHost) != null
    ? openCommunityPostLink(context, uri)
    : openCommunityProfileLink(context, uri);
