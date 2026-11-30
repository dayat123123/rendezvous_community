import 'package:rendezvous_community/src/app/community_host.dart';
import 'package:rendezvous_community/src/features/post_links/domain/share_link_path.dart';

class PostLink {
  const PostLink({required this.code, required this.url, this.appUrl});

  final String code;
  final Uri url;
  final Uri? appUrl;
}

abstract interface class PostLinkRepository {
  Future<PostLink> postLink(String postId);

  Future<String?> resolvePostLink(String code);
}

final _codePattern = RegExp(r'^[A-Za-z0-9]{10}$');

String? communityPostLinkCode(Uri uri, {CommunityHost? host}) => shareLinkSegment(uri, 'p', _codePattern, host: host);
