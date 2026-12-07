import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:path/path.dart' as p;
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/core/storage/file_image_disk_cache.dart';
import 'package:rendezvous_community/src/core/storage/image_disk_cache.dart';

Uint8List _bytes(int length, [int value = 1]) => Uint8List.fromList(List.filled(length, value));

class _RecordingDisk implements ImageDiskCache {
  final reads = <String>[];
  final writes = <String>[];
  int wipes = 0;

  @override
  Future<Uint8List?> read(String key) async {
    reads.add(key);
    return null;
  }

  @override
  Future<void> write(String key, Uint8List bytes) async => writes.add(key);

  @override
  Future<void> wipe() async => wipes++;
}

void main() {
  group('cache keys', () {
    test('signed and authenticated storage URLs map to bucket and path', () {
      const a = 'http://api.test/storage/v1/object/sign/attachments/rooms/r1/u1/x.jpg?token=aaa.bbb.ccc';
      const b = 'http://api.test/storage/v1/object/sign/attachments/rooms/r1/u1/x.jpg?token=zzz.yyy.xxx';
      const c = 'http://api.test/storage/v1/object/authenticated/attachments/rooms/r1/u1/x.jpg';
      expect(imageCacheKeyForUrl(a), 'storage:attachments/rooms/r1/u1/x.jpg');
      expect(imageCacheKeyForUrl(b), imageCacheKeyForUrl(a));
      expect(imageCacheKeyForUrl(c), imageCacheKeyForUrl(a));
      expect(imageCacheKeyForObject('attachments', 'rooms/r1/u1/x.jpg'), imageCacheKeyForUrl(a));
    });

    test('presigned query parameters are dropped and the rest is sorted', () {
      const first = 'https://cdn.test/a.png?w=200&X-Amz-Signature=abc&X-Amz-Date=1&b=2&Expires=10';
      const second = 'https://cdn.test/a.png?b=2&X-Amz-Signature=def&w=200&X-Amz-Date=2&Expires=99#frag';
      expect(imageCacheKeyForUrl(first), 'https://cdn.test/a.png?b=2&w=200');
      expect(imageCacheKeyForUrl(second), imageCacheKeyForUrl(first));
      expect(imageCacheKeyForUrl('https://cdn.test/a.png'), 'https://cdn.test/a.png');
    });
  });

  group('FileImageDiskCache', () {
    late Directory root;
    late String? owner;
    late DateTime clock;

    setUp(() async {
      root = await Directory.systemTemp.createTemp('rc-images-');
      owner = 'u-1';
      clock = DateTime(2026, 11, 3, 10);
    });

    tearDown(() async {
      if (root.existsSync()) await root.delete(recursive: true);
    });

    FileImageDiskCache cache({int maxBytes = 1000, Duration maxAge = const Duration(days: 30)}) => FileImageDiskCache(
      root: () async => root,
      owner: () async => owner,
      config: CommunityImageCacheConfig(maxBytes: maxBytes, maxAge: maxAge),
      clock: () => clock,
    );

    Directory userDir(String id) =>
        Directory(p.join(root.path, FileImageDiskCache.folder, FileImageDiskCache.imagesFolder, id));

    test('stores bytes per user and reloads them in a new instance', () async {
      await cache().write('storage:attachments/a.jpg', _bytes(10));
      expect(userDir('u-1').listSync(), hasLength(1));

      final reopened = cache();
      expect(await reopened.read('storage:attachments/a.jpg'), _bytes(10));
      expect(await reopened.read('storage:attachments/missing.jpg'), isNull);
    });

    test('evicts the least recently used images once the byte budget is exceeded', () async {
      final c = cache(maxBytes: 250);
      await c.write('a', _bytes(100));
      clock = clock.add(const Duration(minutes: 2));
      await c.write('b', _bytes(100));
      clock = clock.add(const Duration(minutes: 2));
      expect(await c.read('a'), isNotNull);
      clock = clock.add(const Duration(minutes: 2));
      await c.write('c', _bytes(100));

      expect(await c.read('b'), isNull);
      expect(await c.read('a'), isNotNull);
      expect(await c.read('c'), isNotNull);
      expect(c.totalBytes, 200);
      expect(userDir('u-1').listSync(), hasLength(2));
    });

    test('skips images larger than the whole budget', () async {
      final c = cache(maxBytes: 50);
      await c.write('big', _bytes(51));
      expect(await c.read('big'), isNull);
    });

    test('expires images older than maxAge, also after a restart', () async {
      final c = cache(maxAge: const Duration(days: 1));
      await c.write('a', _bytes(10));
      await c.write('b', _bytes(10));
      clock = clock.add(const Duration(days: 2));
      expect(await c.read('a'), isNull);

      final reopened = cache(maxAge: const Duration(days: 1));
      expect(await reopened.read('b'), isNull);
      expect(userDir('u-1').listSync(), isEmpty);
    });

    test('a different user never sees and removes the previous user images', () async {
      final c = cache();
      await c.write('storage:attachments/rooms/r1/secret.jpg', _bytes(10));
      owner = 'u-2';
      expect(await c.read('storage:attachments/rooms/r1/secret.jpg'), isNull);
      expect(userDir('u-1').existsSync(), isFalse);
      expect(userDir('u-2').existsSync(), isTrue);
    });

    test('no signed-in owner means no disk access', () async {
      owner = null;
      final c = cache();
      await c.write('a', _bytes(10));
      expect(await c.read('a'), isNull);
      expect(Directory(p.join(root.path, FileImageDiskCache.folder)).existsSync(), isFalse);
    });

    test('wipe removes every cached image', () async {
      final c = cache();
      await c.write('a', _bytes(10));
      await c.wipe();
      expect(
        Directory(p.join(root.path, FileImageDiskCache.folder, FileImageDiskCache.imagesFolder)).existsSync(),
        isFalse,
      );
      expect(await c.read('a'), isNull);
    });
  });

  group('CommunityImageLoader', () {
    test('serves the disk copy before the network and stores network results', () async {
      final disk = _RecordingDisk();
      var requests = 0;
      final headers = <Map<String, String>>[];
      final loader = CommunityImageLoader(
        disk: disk,
        client: MockClient((request) async {
          requests++;
          headers.add(request.headers);
          return http.Response.bytes(_bytes(4), 200);
        }),
      );

      final bytes = await loader.load(
        cacheKey: 'storage:attachments/a.jpg',
        resolve: () async => const AuthorizedImage('http://api.test/a.jpg', {'Authorization': 'Bearer t'}),
      );
      await loader.settled();

      expect(bytes, _bytes(4));
      expect(requests, 1);
      expect(headers.single['Authorization'], 'Bearer t');
      expect(disk.reads, ['storage:attachments/a.jpg']);
      expect(disk.writes, ['storage:attachments/a.jpg']);
    });

    test('fetches stored storage URLs from the configured server', () async {
      final requested = <Uri>[];
      final loader = CommunityImageLoader(
        storageBase: 'https://social.example.net',
        client: MockClient((request) async {
          requested.add(request.url);
          return http.Response.bytes(_bytes(4), 200);
        }),
      );

      await loader.load(
        cacheKey: 'storage:avatars/u/a.jpg',
        resolve: () async =>
            const AuthorizedImage('http://192.168.0.235:8000/storage/v1/object/public/avatars/u/a.jpg', {}),
        persist: false,
      );
      await loader.load(
        cacheKey: 'https://cdn.example.org/b.png',
        resolve: () async => const AuthorizedImage('https://cdn.example.org/b.png', {}),
        persist: false,
      );

      expect(requested.map((u) => '$u'), [
        'https://social.example.net/storage/v1/object/public/avatars/u/a.jpg',
        'https://cdn.example.org/b.png',
      ]);
    });

    test('non-persistent images never touch the disk', () async {
      final disk = _RecordingDisk();
      final loader = CommunityImageLoader(
        disk: disk,
        client: MockClient((request) async => http.Response.bytes(_bytes(4), 200)),
      );
      await loader.load(
        cacheKey: 'storage:cs-documents/rooms/r1/a.pdf',
        resolve: () async => const AuthorizedImage('http://api.test/a', {}),
        persist: false,
      );
      await pumpEventQueue();
      expect(disk.reads, isEmpty);
      expect(disk.writes, isEmpty);
    });

    test('failed responses throw and are not cached', () async {
      final disk = _RecordingDisk();
      final loader = CommunityImageLoader(
        disk: disk,
        client: MockClient((request) async => http.Response('denied', 403)),
      );
      await expectLater(
        loader.load(cacheKey: 'k', resolve: () async => const AuthorizedImage('http://api.test/a', {})),
        throwsA(isA<CommunityImageLoadException>()),
      );
      expect(disk.writes, isEmpty);
    });

    test('a denied image is remembered for a while so rebuilds do not refetch it', () async {
      var requests = 0;
      var now = DateTime.utc(2026, 11, 29, 9);
      final loader = CommunityImageLoader(
        clock: () => now,
        client: MockClient((request) async {
          requests++;
          return http.Response('held', 403);
        }),
      );
      Future<void> load() => expectLater(
        loader.load(
          cacheKey: 'storage:attachments/held.jpg',
          resolve: () async => const AuthorizedImage('http://api.test/h', {}),
        ),
        throwsA(isA<CommunityImageLoadException>().having((e) => e.statusCode, 'statusCode', 403)),
      );

      await load();
      await load();
      expect(requests, 1);

      now = now.add(const Duration(minutes: 6));
      await load();
      expect(requests, 2);

      loader.evictMemory();
      await load();
      expect(requests, 3);
    });

    test('an expired sign-in is not remembered as a denial', () async {
      var requests = 0;
      final loader = CommunityImageLoader(
        client: MockClient((request) async {
          requests++;
          return http.Response('expired', 401);
        }),
      );
      for (var i = 0; i < 2; i++) {
        await expectLater(
          loader.load(cacheKey: 'k', resolve: () async => const AuthorizedImage('http://api.test/a', {})),
          throwsA(isA<CommunityImageLoadException>()),
        );
      }
      expect(requests, 2);
    });

    test('a freshly uploaded image is shown but kept off the disk', () async {
      final now = DateTime.utc(2026, 11, 29, 9);
      String modified(Duration age) {
        final t = now.subtract(age);
        const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
        const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
        String two(int v) => v.toString().padLeft(2, '0');
        return '${days[t.weekday - 1]}, ${two(t.day)} ${months[t.month - 1]} ${t.year} '
            '${two(t.hour)}:${two(t.minute)}:${two(t.second)} GMT';
      }

      final disk = _RecordingDisk();
      final ages = {'fresh': const Duration(minutes: 1), 'old': const Duration(hours: 2)};
      final loader = CommunityImageLoader(
        disk: disk,
        clock: () => now,
        client: MockClient(
          (request) async => http.Response.bytes(
            _bytes(4),
            200,
            headers: {'last-modified': modified(ages[request.url.pathSegments.last]!)},
          ),
        ),
      );

      for (final name in ages.keys) {
        expect(
          await loader.load(
            cacheKey: 'storage:attachments/$name.jpg',
            resolve: () async => AuthorizedImage('http://api.test/$name', const {}),
          ),
          _bytes(4),
        );
      }
      await loader.settled();

      expect(disk.writes, ['storage:attachments/old.jpg']);
    });

    test('a stalled request is abandoned and retried', () async {
      var calls = 0;
      final loader = CommunityImageLoader(
        timeout: const Duration(milliseconds: 50),
        client: MockClient((request) {
          calls++;
          if (calls == 1) return Completer<http.Response>().future;
          return Future.value(http.Response.bytes(_bytes(4), 200));
        }),
      );
      final bytes = await loader.load(
        cacheKey: 'k',
        resolve: () async => const AuthorizedImage('http://api.test/a', {}),
        persist: false,
      );
      expect(bytes, _bytes(4));
      expect(calls, 2);
    });

    test('a request that keeps stalling fails instead of waiting forever', () async {
      var calls = 0;
      final loader = CommunityImageLoader(
        timeout: const Duration(milliseconds: 50),
        client: MockClient((request) {
          calls++;
          return Completer<http.Response>().future;
        }),
      );
      await expectLater(
        loader.load(cacheKey: 'k', resolve: () async => const AuthorizedImage('http://api.test/a', {}), persist: false),
        throwsA(isA<TimeoutException>()),
      );
      expect(calls, 2);
    });
  });
}
