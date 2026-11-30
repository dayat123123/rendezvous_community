import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/features/chat/data/repositories/chat_extras_repository_impl.dart';

import '../../support/fakes.dart';
import '../../support/feature_fakes.dart';
import '../../support/mock_api.dart';

FakeFeatureDependencies _features({bool links = true}) => FakeFeatureDependencies(
  config: loadedConfig(flags: {for (final flag in CommunityFlags.all) flag: true, CommunityFlags.postLinks: links}),
);

class _Profiles extends Fake implements ProfileRepository {
  _Profiles({this.isMe = false, this.blocked = false});

  final bool isMe;
  final bool blocked;

  @override
  Future<UserProfile?> getProfile({String? userId, String? username}) async => UserProfile(
    user: alice,
    followerCount: 3,
    followingCount: 2,
    postCount: 0,
    createdAt: now,
    isMe: isMe,
    isFollowing: false,
    followsMe: false,
    isBlocked: blocked,
  );
}

class _EmptyFeed extends FakeFeedRepository {
  @override
  Future<Paged<Post>> getFeed(FeedScope scope, {String? cursor, int limit = 20}) async => const Paged([]);

  @override
  Future<List<PinnedPost>> getPinned(FeedScope scope) async => const [];
}

Future<void> _pumpProfile(
  WidgetTester tester,
  FakeFeatureDependencies features, {
  bool isMe = false,
  bool blocked = false,
  ValueChanged<CommunityProfileDetails>? onDetails,
}) async {
  addTearDown(features.dispose);
  tester.view.physicalSize = const Size(900, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await pumpFeatureApp(
    tester,
    CommunityUserProfile(
      userId: alice.id,
      builders: onDetails == null
          ? null
          : CommunityProfileBuilders(
              header: (context, d, fallback) {
                onDetails(d);
                return fallback;
              },
            ),
    ),
    dependencies: FakeDependencies(
      feed: _EmptyFeed(),
      profiles: _Profiles(isMe: isMe, blocked: blocked),
    ),
    features: features,
  );
  await tester.pumpAndSettle();
}

Future<void> _pumpButton(
  WidgetTester tester,
  FakeFeatureDependencies features,
  String label,
  Future<void> Function(BuildContext context) onTap, {
  required List<UserSummary> opened,
  List<String>? openedPosts,
  CommunityHost? host,
}) async {
  addTearDown(features.dispose);
  await pumpFeatureApp(
    tester,
    Builder(
      builder: (context) => TextButton(onPressed: () => onTap(context), child: Text(label)),
    ),
    dependencies: FakeDependencies(
      callbacks: CommunityCallbacks(
        onUserTap: (_, user) => opened.add(user),
        onPostTap: openedPosts == null ? null : (_, id) => openedPosts.add(id),
      ),
    ),
    features: features,
    host: host,
  );
}

void _onClipboard(WidgetTester tester, ValueChanged<String?> onCopy) {
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
    if (call.method == 'Clipboard.setData') onCopy((call.arguments as Map)['text'] as String?);
    return null;
  });
  addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
}

void main() {
  group('link parsing', () {
    test('reads the handle from https and app links only', () {
      expect(communityProfileLinkHandle(Uri.parse('https://share.olt.test/u/hidayat_2')), 'hidayat_2');
      expect(communityProfileLinkHandle(Uri.parse('http://192.168.0.235:8000/u/Budi')), 'Budi');
      expect(communityProfileLinkHandle(Uri.parse('olt://u/budi')), 'budi');
      expect(communityProfileLinkHandle(Uri.parse('olt:/u/budi')), 'budi');
      for (final bad in [
        'https://share.olt.test/u/ab',
        'https://share.olt.test/u/${'a' * 31}',
        'https://share.olt.test/x/budi',
        'https://share.olt.test/u/budi/posts',
        'https://share.olt.test/u/bu-di',
        'file://u/budi',
        'olt://user/budi',
        'olt://p/Ab12Cd34Ef',
      ]) {
        expect(communityProfileLinkHandle(Uri.parse(bad)), isNull, reason: bad);
      }
      expect(communityPostLinkCode(Uri.parse('olt://u/Ab12Cd34Ef')), isNull);
    });

    test('honors the host linkSchemes', () {
      const host = CommunityHost(linkSchemes: {'acme'});
      expect(communityProfileLinkHandle(Uri.parse('otherapp://u/budi')), 'budi');
      expect(communityProfileLinkHandle(Uri.parse('ACME://u/budi'), host: host), 'budi');
      expect(communityProfileLinkHandle(Uri.parse('otherapp://u/budi'), host: host), isNull);
      expect(communityProfileLinkHandle(Uri.parse('https://share.olt.test/u/budi'), host: host), 'budi');
    });
  });

  group('repository', () {
    test('creates a profile link and resolves a handle through the RPCs', () async {
      final api = mockApi();
      when(
        () => api.rpcValue('profile_share_link', any()),
      ).thenAnswer((_) async => {'handle': 'budi', 'url': 'https://share.olt.test/u/budi', 'app_url': 'olt://u/budi'});
      when(() => api.rpcValue('resolve_profile_share', any())).thenAnswer((_) async => 'u-b');
      final repo = ChatExtrasRepositoryImpl(api);

      final link = await repo.profileLink('u-b');
      expect(link.handle, 'budi');
      expect(link.url.toString(), 'https://share.olt.test/u/budi');
      expect(link.appUrl.toString(), 'olt://u/budi');
      verify(() => api.rpcValue('profile_share_link', {'p_user_id': 'u-b'})).called(1);

      expect(await repo.resolveProfileLink('Budi'), 'u-b');
      verify(() => api.rpcValue('resolve_profile_share', {'p_handle': 'Budi'})).called(1);
    });

    test('an unknown handle resolves to null and a missing url is an error', () async {
      final api = mockApi();
      when(() => api.rpcValue('resolve_profile_share', any())).thenAnswer((_) async => null);
      when(() => api.rpcValue('profile_share_link', any())).thenAnswer((_) async => {'handle': 'budi', 'url': null});
      final repo = ChatExtrasRepositoryImpl(api);

      expect(await repo.resolveProfileLink('budi'), isNull);
      await expectLater(repo.profileLink('u-b'), throwsA(isA<CommunityException>()));
    });
  });

  group('profile page', () {
    testWidgets('the menu copies the profile link of another user', (tester) async {
      String? copied;
      _onClipboard(tester, (text) => copied = text);
      final features = _features();
      await _pumpProfile(tester, features);

      await tester.tap(find.byType(PopupMenuButton<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Salin tautan profil'));
      await tester.pumpAndSettle();

      expect(copied, 'https://share.olt.test/u/alice');
      expect(features.chatExtras.profileLinkRequests, [alice.id]);
      expect(find.text('Tautan disalin.'), findsOneWidget);
    });

    testWidgets('my own profile gets a menu with only the link actions', (tester) async {
      _onClipboard(tester, (_) {});
      final features = _features();
      await _pumpProfile(tester, features, isMe: true);

      await tester.tap(find.byType(PopupMenuButton<String>));
      await tester.pumpAndSettle();

      expect(find.text('Salin tautan profil'), findsOneWidget);
      expect(find.text('Laporkan'), findsNothing);
      expect(find.text('Blokir'), findsNothing);
    });

    testWidgets('with share links off there is no link action and my profile has no menu', (tester) async {
      final features = _features(links: false);
      CommunityProfileDetails? seen;
      await _pumpProfile(tester, features, isMe: true, onDetails: (d) => seen = d);

      expect(seen!.onCopyLink, isNull);
      expect(seen!.onShareLink, isNull);
      expect(find.byType(PopupMenuButton<String>), findsNothing);
    });

    testWidgets('a blocked profile offers no link', (tester) async {
      final features = _features();
      CommunityProfileDetails? seen;
      await _pumpProfile(tester, features, blocked: true, onDetails: (d) => seen = d);

      expect(seen!.onCopyLink, isNull);
      await tester.tap(find.byType(PopupMenuButton<String>));
      await tester.pumpAndSettle();
      expect(find.text('Salin tautan profil'), findsNothing);
    });

    testWidgets('phones can share the profile to other apps', (tester) async {
      CommunityProfileDetails? seen;
      await _pumpProfile(tester, _features(), onDetails: (d) => seen = d);
      expect(seen!.onShareLink, isNotNull);
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));

    testWidgets('Windows only copies the profile link', (tester) async {
      CommunityProfileDetails? seen;
      await _pumpProfile(tester, _features(), onDetails: (d) => seen = d);
      expect(seen!.onCopyLink, isNotNull);
      expect(seen!.onShareLink, isNull);
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
  });

  group('opening links', () {
    testWidgets('openCommunityProfileLink opens the profile or says it is unavailable', (tester) async {
      final opened = <UserSummary>[];
      final features = _features();
      features.chatExtras.resolvedProfiles['budi'] = 'u-b';
      await _pumpButton(tester, features, 'buka', (context) async {
        await openCommunityProfileLink(context, Uri.parse('olt://u/budi'));
        if (context.mounted) await openCommunityProfileLink(context, Uri.parse('https://share.olt.test/u/hilang'));
      }, opened: opened);

      await tester.tap(find.text('buka'));
      await tester.pumpAndSettle();

      expect(opened.map((u) => (u.id, u.username)), [('u-b', 'budi')]);
      expect(find.text('Profil dari tautan ini tidak tersedia.'), findsOneWidget);
    });

    testWidgets('openCommunityShareLink handles post and profile links and ignores others', (tester) async {
      final opened = <UserSummary>[];
      final posts = <String>[];
      final results = <bool>[];
      final features = _features();
      features.chatExtras.resolvedProfiles['budi'] = 'u-b';
      features.chatExtras.resolvedLinks['Ab12Cd34Ef'] = 'p-9';
      await _pumpButton(
        tester,
        features,
        'buka',
        (context) async {
          for (final link in ['olt://u/budi', 'olt://p/Ab12Cd34Ef', 'https://share.olt.test/x/budi']) {
            if (!context.mounted) return;
            results.add(await openCommunityShareLink(context, Uri.parse(link)));
          }
        },
        opened: opened,
        openedPosts: posts,
      );

      await tester.tap(find.text('buka'));
      await tester.pumpAndSettle();

      expect(results, [true, true, false]);
      expect(opened.single.id, 'u-b');
      expect(posts, ['p-9']);
    });

    testWidgets('openCommunityShareLink follows the host linkSchemes from the scope', (tester) async {
      final opened = <UserSummary>[];
      final posts = <String>[];
      final results = <bool>[];
      final features = _features();
      features.chatExtras.resolvedProfiles['budi'] = 'u-b';
      features.chatExtras.resolvedLinks['Ab12Cd34Ef'] = 'p-9';
      await _pumpButton(
        tester,
        features,
        'buka',
        (context) async {
          for (final link in ['olt://u/budi', 'olt://p/Ab12Cd34Ef', 'acme://u/budi', 'acme://p/Ab12Cd34Ef']) {
            if (!context.mounted) return;
            results.add(await openCommunityShareLink(context, Uri.parse(link)));
          }
        },
        opened: opened,
        openedPosts: posts,
        host: const CommunityHost(linkSchemes: {'acme'}),
      );

      await tester.tap(find.text('buka'));
      await tester.pumpAndSettle();

      expect(results, [false, false, true, true]);
      expect(opened.single.id, 'u-b');
      expect(posts, ['p-9']);
    });

    testWidgets('a profile link tapped in the app opens the profile without the external link dialog', (tester) async {
      final opened = <UserSummary>[];
      final features = _features();
      features.chatExtras.resolvedProfiles['budi'] = 'u-b';
      await _pumpButton(
        tester,
        features,
        'tautan',
        (context) => openCommunityLink(context, Uri.parse('https://share.olt.test/u/budi')),
        opened: opened,
      );

      await tester.tap(find.text('tautan'));
      await tester.pumpAndSettle();

      expect(opened.single.id, 'u-b');
      expect(find.byType(AlertDialog), findsNothing);
    });

    testWidgets('an unknown /u/ link from another site still asks before opening', (tester) async {
      final features = _features();
      await _pumpButton(
        tester,
        features,
        'tautan',
        (context) => openCommunityLink(context, Uri.parse('https://other.example/u/someone')),
        opened: <UserSummary>[],
      );

      await tester.tap(find.text('tautan'));
      await tester.pumpAndSettle();

      expect(features.chatExtras.profileResolveRequests, ['someone']);
      expect(find.byType(AlertDialog), findsOneWidget);
    });
  });
}
