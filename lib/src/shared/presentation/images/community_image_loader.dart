import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/painting.dart';
import 'package:http/http.dart' as http;
import 'package:rendezvous_community/src/core/network/authorized_image.dart';
import 'package:rendezvous_community/src/core/network/storage_url.dart';
import 'package:rendezvous_community/src/core/storage/image_disk_cache.dart';

class CommunityImageLoadException implements Exception {
  const CommunityImageLoadException(this.statusCode);

  final int statusCode;

  @override
  String toString() => 'CommunityImageLoadException($statusCode)';
}

class CommunityImageLoader {
  CommunityImageLoader({
    this._disk = const NoImageDiskCache(),
    http.Client? client,
    this.timeout = const Duration(seconds: 30),
    this.attempts = 2,
    this.deniedFor = const Duration(minutes: 5),
    this.freshFor = const Duration(minutes: 10),
    this.storageBase,
    DateTime Function()? clock,
  }) : _client = client,
       _ownsClient = client == null,
       _clock = clock ?? DateTime.now;

  static const _deniedStatuses = {400, 403, 404};

  static final CommunityImageLoader fallback = CommunityImageLoader();

  final ImageDiskCache _disk;
  final Duration timeout;
  final int attempts;
  final Duration deniedFor;
  final Duration freshFor;
  final String? storageBase;
  final DateTime Function() _clock;
  http.Client? _client;
  final bool _ownsClient;
  final _denied = <String, (int, DateTime)>{};
  final _memoryKeys = <Object>{};
  final _writes = <Future<void>>{};
  int _generation = 0;

  ImageDiskCache get disk => _disk;

  int get generation => _generation;

  String resolveUrl(String url) => rebaseStorageUrl(url, storageBase);

  void remember(Object key) => _memoryKeys.add(key);

  Future<Uint8List> load({
    required String cacheKey,
    required Future<AuthorizedImage> Function() resolve,
    bool persist = true,
  }) async {
    final generation = _generation;
    if (_denied[cacheKey] case (final status, final at)) {
      if (_clock().difference(at) < deniedFor) throw CommunityImageLoadException(status);
      _denied.remove(cacheKey);
    }
    if (persist) {
      final cached = await _disk.read(cacheKey).catchError((Object _) => null);
      if (cached != null) return cached;
    }
    final response = await _fetch(resolve);
    final bytes = response.bodyBytes;
    if (response.statusCode != 200 || bytes.isEmpty) {
      if (_deniedStatuses.contains(response.statusCode)) _denied[cacheKey] = (response.statusCode, _clock());
      throw CommunityImageLoadException(response.statusCode);
    }
    if (persist && generation == _generation && !_fresh(response)) {
      late final Future<void> write;
      write = _disk.write(cacheKey, bytes).catchError((Object _) {}).whenComplete(() => _writes.remove(write));
      _writes.add(write);
    }
    return bytes;
  }

  Future<http.Response> _fetch(Future<AuthorizedImage> Function() resolve) async {
    for (var attempt = 1; ; attempt++) {
      final target = await resolve();
      final client = _client ??= http.Client();
      try {
        return await client.get(Uri.parse(resolveUrl(target.url)), headers: target.headers).timeout(timeout);
      } on TimeoutException {
        if (attempt >= attempts) rethrow;
      }
    }
  }

  bool _fresh(http.Response response) {
    final modified = _parseHttpDate(response.headers['last-modified']);
    return modified != null && _clock().difference(modified) < freshFor;
  }

  void evictMemory() {
    _generation++;
    _denied.clear();
    if (_memoryKeys.isEmpty) return;
    final cache = PaintingBinding.instance.imageCache;
    for (final key in _memoryKeys) {
      cache.evict(key);
    }
    _memoryKeys.clear();
  }

  Future<void> settled() => Future.wait([..._writes]);

  Future<void> wipe() async {
    evictMemory();
    await settled();
    await _disk.wipe();
  }

  void dispose() {
    if (_ownsClient) _client?.close();
    _client = null;
  }
}

const _httpMonths = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

final _httpDate = RegExp(r'^[A-Za-z]{3}, (\d{1,2}) ([A-Za-z]{3}) (\d{4}) (\d{2}):(\d{2}):(\d{2}) GMT$');

DateTime? _parseHttpDate(String? value) {
  final match = _httpDate.firstMatch(value?.trim() ?? '');
  if (match == null) return null;
  final month = _httpMonths.indexOf(match.group(2)!) + 1;
  if (month == 0) return null;
  int part(int i) => int.parse(match.group(i)!);
  return DateTime.utc(part(3), month, part(1), part(4), part(5), part(6));
}
