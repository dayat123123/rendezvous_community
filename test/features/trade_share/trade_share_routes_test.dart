import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/rendezvous_community.dart';

import '../../support/fakes.dart';
import '../../support/trade_share_fakes.dart';

class _Profiles extends Fake implements ProfileRepository {
  @override
  Future<UserProfile?> getProfile({String? userId, String? username}) async => UserProfile(
    user: alice,
    followerCount: 1,
    followingCount: 1,
    postCount: 0,
    createdAt: now,
    isMe: false,
    isFollowing: true,
    followsMe: false,
    isBlocked: false,
  );
}

class _EmptyFeed extends FakeFeedRepository {
  @override
  Future<Paged<Post>> getFeed(FeedScope scope, {String? cursor, int limit = 20}) async => const Paged([]);

  @override
  Future<List<PinnedPost>> getPinned(FeedScope scope) async => const [];
}

void main() {
  testWidgets('host routes open every trade sharing screen instead of pushing library pages', (tester) async {
    final opened = <String>[];
    final routes = CommunityTradeShareRoutes(
      settings: (context) async => opened.add('settings'),
      subscriptions: (context) async => opened.add('subscriptions'),
      subscribers: (context, {required requests}) async => opened.add('subscribers:$requests'),
      activityFeed: (context) async => opened.add('feed'),
      activity: (context, activityId, activity) async => opened.add('activity:$activityId:${activity?.stock}'),
    );
    final trade = FakeTradeShareDependencies(FakeTradeShareRepository(status: tradeStatus()));
    addTearDown(trade.dispose);
    await pumpTradeApp(
      tester,
      CommunityTradeShareBuildersScope(
        builders: CommunityTradeShareBuilders(routes: routes),
        child: Builder(
          builder: (context) => Column(
            children: [
              TextButton(onPressed: () => openCommunityTradeShare(context), child: const Text('a')),
              TextButton(onPressed: () => openCommunityTradeSubscriptions(context), child: const Text('b')),
              TextButton(
                onPressed: () => openCommunityTradeSubscribers(context, requests: true),
                child: const Text('c'),
              ),
              TextButton(onPressed: () => openCommunityTradeActivityFeed(context), child: const Text('d')),
              TextButton(
                onPressed: () => openCommunityTradeActivity(context, 'act-1', activity: tradeActivity()),
                child: const Text('e'),
              ),
            ],
          ),
        ),
      ),
      trade: trade,
    );

    for (final label in ['a', 'b', 'c', 'd', 'e']) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    expect(opened, ['settings', 'subscriptions', 'subscribers:true', 'feed', 'activity:act-1:BBCA']);
    expect(find.byType(CommunityTradeSharePage), findsNothing);
    expect(find.byType(CommunityTradeActivityPage), findsNothing);
  });

  testWidgets('the risk statement opens through the host document route', (tester) async {
    CommunityTradeDocumentDetails? shown;
    final repo = FakeTradeShareRepository(profile: tradeProfile());
    final trade = FakeTradeShareDependencies(repo);
    addTearDown(trade.dispose);
    repo.nextProfile = tradeProfile(subscription: const TradeSubscription(status: TradeSubscriptionStatus.active));
    await pumpTradeApp(
      tester,
      CommunityTradeShareBuildersScope(
        builders: CommunityTradeShareBuilders(
          routes: CommunityTradeShareRoutes(
            document: (context, details) async {
              shown = details;
              return true;
            },
          ),
        ),
        child: CommunityUserProfile(userId: alice.id),
      ),
      trade: trade,
      dependencies: FakeDependencies(feed: _EmptyFeed(), profiles: _Profiles()),
      locale: const Locale('en'),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('trade-bell')));
    await tester.pumpAndSettle();

    expect(shown?.document.id, 'doc-risk');
    expect(shown?.title, 'Risk statement');
    expect(shown?.acceptLabel, isNotNull);
    expect(shown?.confirmLabel, isNotNull);
    expect(find.byType(AlertDialog), findsNothing);
    expect(repo.subscribes.single, (alice.id, 'doc-risk'));
  });

  testWidgets('the terms open with the title in the app language, not the document title', (tester) async {
    CommunityTradeDocumentDetails? shown;
    final trade = FakeTradeShareDependencies(FakeTradeShareRepository(status: tradeStatus()));
    addTearDown(trade.dispose);
    await pumpTradeApp(
      tester,
      CommunityTradeShareBuildersScope(
        builders: CommunityTradeShareBuilders(
          routes: CommunityTradeShareRoutes(
            document: (context, details) async {
              shown = details;
              return false;
            },
          ),
        ),
        child: const CommunityTradeShareSettings(),
      ),
      trade: trade,
      locale: const Locale('en'),
      size: const Size(900, 3000),
    );
    await tester.pumpAndSettle();

    expect(find.text('Trade Sharing Terms'), findsOneWidget);
    expect(find.text('S&K Berbagi Trade'), findsNothing);
    await tester.tap(find.text('Read the terms'));
    await tester.pumpAndSettle();
    expect(shown?.document.id, 'doc-terms');
    expect(shown?.title, 'Trade Sharing Terms');
  });
}
