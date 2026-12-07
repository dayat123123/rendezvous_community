final _serverObject = RegExp(r'/(?:storage/v1/(?:object|render/image)|media/v1/object)/.+$');
final _trailingSlashes = RegExp(r'/+$');

String rebaseStorageUrl(String url, String? base) {
  if (base == null || base.isEmpty) return url;
  final source = Uri.tryParse(url);
  final target = Uri.tryParse(base);
  if (source == null || target == null || !_web(source) || !_web(target)) return url;
  final match = _serverObject.firstMatch(source.path);
  if (match == null) return url;
  final query = source.hasQuery ? '?${source.query}' : '';
  final rebased = '${target.origin}${target.path.replaceAll(_trailingSlashes, '')}${match.group(0)}$query';
  return rebased == url ? url : rebased;
}

bool _web(Uri uri) => (uri.scheme == 'https' || uri.scheme == 'http') && uri.host.isNotEmpty && uri.userInfo.isEmpty;
