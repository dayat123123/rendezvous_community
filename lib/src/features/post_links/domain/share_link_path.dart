import 'package:rendezvous_community/src/app/community_host.dart';

final _appScheme = RegExp(r'^[a-z][a-z0-9+.-]{1,30}$');

String? shareLinkSegment(Uri uri, String kind, RegExp pattern, {CommunityHost? host}) {
  final scheme = uri.scheme.toLowerCase();
  final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
  final String? value;
  if (scheme == 'http' || scheme == 'https') {
    value = segments.length == 2 && segments.first == kind ? segments.last : null;
  } else if (_appScheme.hasMatch(scheme) &&
      scheme != 'file' &&
      (host ?? CommunityHost.current).acceptsLinkScheme(scheme)) {
    value = uri.host == kind && segments.length == 1
        ? segments.first
        : uri.host.isEmpty && segments.length == 2 && segments.first == kind
        ? segments.last
        : null;
  } else {
    value = null;
  }
  return value != null && pattern.hasMatch(value) ? value : null;
}
