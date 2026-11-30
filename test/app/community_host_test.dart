import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/core/storage/image_disk_cache.dart';
import 'package:rendezvous_community/src/core/storage/memory_offline_store.dart';

const _acme = CommunityHost(name: 'Acme', source: 'acme', linkSchemes: {'acme'});

AppNotification _notification(Map<String, Object?> payload) => AppNotification(
  id: 'n-1',
  type: NotificationType.announcement,
  payload: payload,
  createdAt: DateTime.utc(2026, 11, 3),
  cursor: 'c-1',
);

void main() {
  group('CommunityHost', () {
    test('defaults to the OLT host and accepts any app scheme', () {
      const host = CommunityHost();
      expect(host.name, 'OLT');
      expect(host.source, 'olt');
      expect(host.linkSchemes, isEmpty);
      expect(host.typePrefix, 'olt.');
      expect(host.acceptsLinkScheme('otherapp'), isTrue);
      expect(host.acceptsLinkScheme('olt'), isTrue);
    });

    test('restricts app schemes case-insensitively when linkSchemes is set', () {
      const host = CommunityHost(linkSchemes: {'OLT', 'oltpro'});
      expect(host.acceptsLinkScheme('olt'), isTrue);
      expect(host.acceptsLinkScheme('OLT'), isTrue);
      expect(host.acceptsLinkScheme('oltpro'), isTrue);
      expect(host.acceptsLinkScheme('otherapp'), isFalse);
    });

    test('recognizes its own source and type prefix', () {
      expect(_acme.isSource('acme'), isTrue);
      expect(_acme.isSource('olt'), isFalse);
      expect(_acme.ownsType('acme.trade'), isTrue);
      expect(_acme.ownsType('olt.trade'), isFalse);
      expect(_acme.ownsType(null), isFalse);
    });

    test('compares by value', () {
      expect(const CommunityHost(linkSchemes: {'a', 'b'}), const CommunityHost(linkSchemes: {'b', 'a'}));
      expect(const CommunityHost(name: 'A'), isNot(const CommunityHost(name: 'B')));
    });

    test('falls back to the default host when the package is not initialized', () {
      expect(RendezvousCommunity.isInitialized, isFalse);
      expect(CommunityHost.current, const CommunityHost());
    });

    testWidgets('CommunityHostScope provides the host to descendants', (tester) async {
      late CommunityHost inside;
      late CommunityHost outside;
      await tester.pumpWidget(
        Column(
          children: [
            Builder(
              builder: (context) {
                outside = CommunityHostScope.of(context);
                return const SizedBox();
              },
            ),
            CommunityHostScope(
              host: _acme,
              child: Builder(
                builder: (context) {
                  inside = context.communityHost;
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      );
      expect(inside, _acme);
      expect(outside, const CommunityHost());
    });

    testWidgets('a created instance carries its host and serves it to widgets under its CommunityScope', (
      tester,
    ) async {
      final community = (await tester.runAsync(
        () async => RendezvousCommunity.create(
          supabaseUrl: 'http://api.test',
          anonKey: 'anon',
          tokenProvider: () async => 'host-token',
          host: _acme,
          trackDelivery: false,
          offlineStores: MemoryOfflineStoreFactory(),
          imageDiskCache: const NoImageDiskCache(),
          clearDownloads: () async {},
          httpClient: MockClient((request) async => http.Response('[]', 200, request: request)),
        ),
      ))!;
      expect(community.host, _acme);

      late CommunityHost seen;
      await tester.pumpWidget(
        CommunityScope(
          dependencies: community,
          child: Builder(
            builder: (context) {
              seen = context.communityHost;
              return const SizedBox();
            },
          ),
        ),
      );
      expect(seen, _acme);
      await tester.runAsync(community.dispose);
    });
  });

  group('host-originated payloads follow the configured source', () {
    test('isHostPush', () {
      expect(isHostPush({'source': 'olt', 'kind': 'olt.trade'}), isTrue);
      expect(isHostPush({'kind': 'olt.funds'}), isTrue);
      expect(isHostPush({'source': 'olt'}, host: _acme), isFalse);
      expect(isHostPush({'source': 'acme'}, host: _acme), isTrue);
      expect(isHostPush({'kind': 'acme.trade'}, host: _acme), isTrue);
      expect(isHostPush({'kind': 'appeal'}, host: _acme), isFalse);
    });

    test('AppNotification.isHost and isFromHost', () {
      final olt = _notification({'source': 'olt', 'kind': 'olt.trade', 'category': 'info'});
      final acme = _notification({'source': 'acme', 'kind': 'acme.trade', 'category': 'important'});
      expect(olt.isHost, isTrue);
      expect(acme.isHost, isFalse);
      expect(acme.isFromHost(_acme), isTrue);
      expect(olt.isFromHost(_acme), isFalse);
      expect(acme.hostKind, 'acme.trade');
      expect(acme.hostCategory, 'important');
    });

    test('notification preference types', () {
      expect(isHostNotificationType('olt.trade'), isTrue);
      expect(isHostNotificationType('olt.trade', host: _acme), isFalse);
      expect(isHostNotificationType('acme.trade', host: _acme), isTrue);
      const pref = NotificationTypePreference(type: 'acme.funds');
      expect(pref.isHost, isFalse);
      expect(pref.isFromHost(_acme), isTrue);
      expect(notificationHostInfoType, 'olt.info');
    });
  });
}
