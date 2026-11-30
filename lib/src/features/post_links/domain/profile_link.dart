import 'package:rendezvous_community/src/app/community_host.dart';
import 'package:rendezvous_community/src/features/post_links/domain/share_link_path.dart';

class ProfileLink {
  const ProfileLink({required this.handle, required this.url, this.appUrl});

  final String handle;
  final Uri url;
  final Uri? appUrl;
}

abstract interface class ProfileLinkRepository {
  Future<ProfileLink> profileLink(String? userId);

  Future<String?> resolveProfileLink(String handle);
}

final _handlePattern = RegExp(r'^[A-Za-z0-9_]{3,30}$');

String? communityProfileLinkHandle(Uri uri, {CommunityHost? host}) =>
    shareLinkSegment(uri, 'u', _handlePattern, host: host);
