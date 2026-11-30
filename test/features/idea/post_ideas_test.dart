import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/features/compose/presentation/cubit/compose_cubit.dart';
import 'package:rendezvous_community/src/features/feed/data/models/feed_post_model.dart';
import 'package:rendezvous_community/src/features/feed/data/repositories/feed_repository_impl.dart';
import 'package:rendezvous_community/src/features/feed/presentation/widgets/post_card.dart';
import 'package:rendezvous_community/src/features/notifications/presentation/widgets/community_notification_settings.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/gen/community_localizations.dart';

import '../../support/fakes.dart';
import '../../support/mock_api.dart';

Map<String, dynamic> _ideaJson({String status = 'open', bool author = false}) => {
  'stock_code': 'BBCA',
  'direction': 'bullish',
  'target_price': 10500,
  'stop_price': '9000',
  'horizon_days': 20,
  'status': status,
  'void_reason': status == 'void' ? 'price_gap' : null,
  'entry_date': '2026-11-20',
  'entry_price': 9800,
  'days_used': 4,
  'last_close': status == 'open' ? 10100 : null,
  'last_close_date': status == 'open' ? '2026-11-26' : null,
  'last_change_pct': status == 'open' ? 3.06 : null,
  'resolved_date': status == 'target_hit' ? '2026-11-27' : null,
  'result_price': status == 'target_hit' ? 10500 : null,
  'change_pct': status == 'target_hit' ? 7.14 : null,
  'close_requested': false,
  'is_following': false,
  'follower_count': author ? 3 : null,
  'can_follow': !author && (status == 'open' || status == 'pending'),
  'can_close': author && (status == 'open' || status == 'pending'),
  'created_at': '2026-11-20T02:00:00+00:00',
};

class _IdeaFeed extends FakeFeedRepository implements IdeaRepository {
  _IdeaFeed({this.config = const IdeaConfig(enabled: true, canCreate: true, horizons: [5, 20, 60], maxOpen: 20)});

  final IdeaConfig config;
  final created = <Map<String, Object?>>[];
  final follows = <(String, bool)>[];
  final closes = <String>[];

  @override
  Future<IdeaConfig> ideaConfig() async => config;

  @override
  Future<Post> createIdeaPost({
    required String body,
    required IdeaDraft idea,
    List<Attachment> attachments = const [],
    String? clientId,
    CommentAudience? commentAudience,
  }) async {
    created.add({'body': body, 'idea': idea.toJson()});
    return Post(id: 'p-new', author: me, body: body, createdAt: now, cursor: 'c');
  }

  @override
  Future<PostIdea> followIdea(String postId, {bool follow = true}) async {
    follows.add((postId, follow));
    return parseIdea(_ideaJson())!.copyWith(isFollowing: follow);
  }

  @override
  Future<PostIdea> closeIdea(String postId) async {
    closes.add(postId);
    return parseIdea(_ideaJson(author: true))!.copyWith(closeRequested: true, canClose: false);
  }
}

PostIdea? parseIdea(Map<String, dynamic> json) =>
    FeedPostModel.fromJson({...feedRow('p-1'), 'idea': json}).toEntity().idea;

class _NoMedia extends Fake implements MediaRepository {}

class _Stocks extends Fake implements StockRepository {}

const _indices = [
  MarketInstrument(code: 'IHSG', name: 'Indeks Harga Saham Gabungan', aliases: ['COMPOSITE', 'JCI']),
  MarketInstrument(code: 'LQ45', name: 'Indeks LQ45', position: 1),
];

FakeDependencies _withIndices({FakeFeedRepository? feed, CommunityStockSearch? stockSearch}) {
  final stocks = _Stocks();
  MarketInstrumentDirectory.forSource(stocks).replace(_indices);
  return FakeDependencies(
    feed: feed,
    stocks: stocks,
    callbacks: CommunityCallbacks(stockSearch: stockSearch),
  );
}

Future<void> _pump(
  WidgetTester tester,
  Widget child, {
  FakeFeedRepository? feed,
  FakeDependencies? dependencies,
}) async {
  tester.view.physicalSize = const Size(900, 1800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('id'),
      localizationsDelegates: communityLocalizationsDelegates,
      supportedLocales: CommunityLocalizations.supportedLocales,
      home: Scaffold(
        body: CommunityScope(
          dependencies: dependencies ?? FakeDependencies(feed: feed),
          child: SingleChildScrollView(child: child),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('IDX tick sizes', () {
    test('follow the exchange price bands', () {
      expect([199, 200, 499, 500, 1999, 2000, 4999, 5000].map(idxTickSize), [1, 2, 2, 5, 5, 10, 10, 25]);
      expect(isIdxPrice(198), isTrue);
      expect(isIdxPrice(201), isFalse);
      expect(isIdxPrice(1995), isTrue);
      expect(isIdxPrice(2005), isFalse);
      expect(isIdxPrice(10525), isTrue);
      expect(isIdxPrice(10510), isFalse);
      expect(isIdxPrice(0), isFalse);
    });

    test('a draft checks the stock, tick sizes and the side of the stop', () {
      const draft = IdeaDraft(stockCode: 'bbca', horizonDays: 20, targetPrice: 10500, stopPrice: 9000);
      expect(draft.problem, isNull);
      expect(draft.toJson(), {
        'stock_code': 'BBCA',
        'direction': 'bullish',
        'horizon_days': 20,
        'target_price': 10500,
        'stop_price': 9000,
      });
      expect(draft.copyWith(stockCode: r'$X').problem, IdeaDraftProblem.stock);
      expect(draft.copyWith(targetPrice: 10510).problem, IdeaDraftProblem.targetPrice);
      expect(draft.copyWith(stopPrice: 9010).problem, IdeaDraftProblem.stopPrice);
      expect(draft.copyWith(stopPrice: 11000).problem, IdeaDraftProblem.levels);
      expect(draft.copyWith(direction: IdeaDirection.bearish).problem, IdeaDraftProblem.levels);
      expect(const IdeaDraft(stockCode: 'TLKM', horizonDays: 5).problem, isNull);
    });
  });

  group('parsing', () {
    test('reads the idea of a feed post, including numbers sent as text', () {
      final idea = parseIdea(_ideaJson())!;
      expect(idea.stockCode, 'BBCA');
      expect(idea.direction, IdeaDirection.bullish);
      expect(idea.status, IdeaStatus.open);
      expect(idea.targetPrice, 10500);
      expect(idea.stopPrice, 9000);
      expect(idea.entryPrice, 9800);
      expect(idea.lastChangePct, 3.06);
      expect(idea.entryDate, DateTime(2026, 11, 20));
      expect(idea.canFollow, isTrue);
      expect(parseIdea(_ideaJson(status: 'void'))!.status, IdeaStatus.voided);
      expect(FeedPostModel.fromJson(feedRow('p-2')).toEntity().idea, isNull);
      expect(parseIdea({'stock_code': 'BBCA', 'status': 'open'}), isNull);
    });
  });

  group('FeedRepositoryImpl ideas', () {
    late MockApi api;

    setUp(() => api = mockApi());

    test('reads the idea config', () async {
      when(() => api.rpcValue('idea_config')).thenAnswer(
        (_) async => {
          'enabled': true,
          'horizons': [5, 20, 60],
          'max_open': 20,
          'entry_cutoff': '15:50',
          'open_count': 2,
          'can_create': true,
        },
      );
      expect(
        await FeedRepositoryImpl(api).ideaConfig(),
        const IdeaConfig(
          enabled: true,
          horizons: [5, 20, 60],
          maxOpen: 20,
          entryCutoff: '15:50',
          openCount: 2,
          canCreate: true,
        ),
      );
    });

    test('createIdeaPost sends p_idea without a sentiment', () async {
      when(() => api.rpcRows('create_post', any())).thenAnswer(
        (_) async => [
          {...feedRow('p-new'), 'idea': _ideaJson(status: 'pending')},
        ],
      );
      final post = await FeedRepositoryImpl(api).createIdeaPost(
        body: r'Pantau $BBCA @Budi',
        idea: const IdeaDraft(stockCode: 'BBCA', horizonDays: 20, targetPrice: 10500),
      );
      final params = verify(() => api.rpcRows('create_post', captureAny())).captured.single as Map<String, Object?>;
      expect(params['p_body'], r'Pantau $BBCA @budi');
      expect(params['p_idea'], {
        'stock_code': 'BBCA',
        'direction': 'bullish',
        'horizon_days': 20,
        'target_price': 10500,
        'stop_price': null,
      });
      expect(params.containsKey('p_sentiment'), isFalse);
      expect(params.containsKey('p_poll'), isFalse);
      expect(post.idea?.status, IdeaStatus.pending);
    });

    test('follow and close return the updated idea', () async {
      when(() => api.rpcValue('follow_post_idea', any())).thenAnswer((_) async => _ideaJson());
      when(() => api.rpcValue('close_post_idea', any())).thenAnswer((_) async => _ideaJson(author: true));
      final repo = FeedRepositoryImpl(api);

      expect((await repo.followIdea('p-1', follow: false)).stockCode, 'BBCA');
      verify(() => api.rpcValue('follow_post_idea', {'p_post_id': 'p-1', 'p_follow': false})).called(1);
      expect((await repo.closeIdea('p-1')).canClose, isTrue);
      verify(() => api.rpcValue('close_post_idea', {'p_post_id': 'p-1'})).called(1);
    });

    test('a missing idea in the answer is an idea_not_found error', () async {
      when(() => api.rpcValue('close_post_idea', any())).thenAnswer((_) async => null);
      await expectLater(
        FeedRepositoryImpl(api).closeIdea('p-1'),
        throwsA(isA<CommunityException>().having((e) => e.code, 'code', 'idea_not_found')),
      );
    });
  });

  group('ComposeCubit ideas', () {
    test('needs a config that allows creating ideas', () async {
      final off = ComposeCubit(
        feed: _IdeaFeed(config: const IdeaConfig(enabled: true, horizons: [5])),
        media: _NoMedia(),
      );
      await off.loadIdeaConfig();
      off.addIdea();
      expect(off.state.ideaAvailable, isFalse);
      expect(off.state.idea, isNull);

      final plain = ComposeCubit(feed: FakeFeedRepository(), media: _NoMedia());
      await plain.loadIdeaConfig();
      expect(plain.state.ideaConfig, isNull);
    });

    test('an idea takes the first cashtag, follows the sentiment row and rules out polls', () async {
      final cubit = ComposeCubit(feed: _IdeaFeed(), media: _NoMedia());
      await cubit.loadIdeaConfig();
      cubit.bodyChanged(r'Pantau $tlkm dan $BBCA');
      cubit.setSentiment(Sentiment.bearish);
      cubit.addIdea();

      expect(cubit.state.idea, const IdeaDraft(stockCode: 'TLKM', direction: IdeaDirection.bearish, horizonDays: 5));
      expect(cubit.state.canAddPoll, isFalse);
      cubit.setSentiment(Sentiment.bullish);
      expect(cubit.state.idea!.direction, IdeaDirection.bullish);
      cubit.setSentiment(Sentiment.neutral);
      cubit.setSentiment(null);
      expect(cubit.state.effectiveSentiment, Sentiment.bullish);

      cubit.removeIdea();
      expect(cubit.state.effectiveSentiment, Sentiment.bearish);
      cubit.addPoll();
      expect(cubit.state.canAddIdea, isFalse);
    });

    test('posting adds the cashtag when the body does not mention the stock', () async {
      final feed = _IdeaFeed();
      final cubit = ComposeCubit(feed: feed, media: _NoMedia());
      await cubit.loadIdeaConfig();
      cubit.addIdea(stockCode: 'BBCA');

      final post = await cubit.submit('Menurut saya akan naik');

      expect(post, isNotNull);
      expect(feed.created.single['body'], r'Menurut saya akan naik $BBCA');
      expect(cubit.state.idea, isNull);
      expect(cubit.state.ideaConfig?.openCount, 1);
    });

    test('an idea on another stock than the post mentions is not sent', () async {
      final feed = _IdeaFeed();
      final cubit = ComposeCubit(feed: feed, media: _NoMedia());
      await cubit.loadIdeaConfig();
      cubit.bodyChanged(r'Pantau $BBCA');
      cubit.addIdea(stockCode: 'BBRI');

      expect(cubit.state.bodyStocks, ['BBCA']);
      expect(cubit.state.ideaStockMismatch, isTrue);
      expect(await cubit.submit(r'Pantau $BBCA'), isNull);
      expect(feed.created, isEmpty);
      expect((cubit.state.error! as CommunityException).code, 'idea_stock_mismatch');

      expect(await cubit.submit(r'Pantau $BBCA dan $bbri'), isNotNull);
      expect(feed.created.single['body'], r'Pantau $BBCA dan $bbri');
    });

    test('an invalid idea is not sent', () async {
      final feed = _IdeaFeed();
      final cubit = ComposeCubit(feed: feed, media: _NoMedia());
      await cubit.loadIdeaConfig();
      cubit.addIdea(stockCode: 'BBCA');
      cubit.updateIdea(cubit.state.idea!.copyWith(targetPrice: 10510));

      expect(await cubit.submit(r'$BBCA'), isNull);
      expect(feed.created, isEmpty);
      expect((cubit.state.error! as CommunityException).code, 'invalid_idea_draft');
    });

    test('withCashtag keeps a body that already names the stock', () {
      expect(withCashtag(r'Lihat $bbca', 'BBCA'), r'Lihat $bbca');
      expect(withCashtag('Lihat', 'BBCA'), r'Lihat $BBCA');
    });
  });

  group('composer', () {
    testWidgets('the editor points out a stock the post does not mention and offers the mentioned one', (tester) async {
      await _pump(
        tester,
        const CommunityComposePost(initialStock: 'BBCA', initialAction: CommunityComposerAction.idea),
        feed: _IdeaFeed(),
      );
      final stock = find.byKey(const ValueKey('idea-stock'));
      expect(tester.widget<TextField>(stock).controller!.text, 'BBCA');
      expect(find.byKey(const ValueKey('idea-stock-mismatch')), findsNothing);

      await tester.enterText(stock, 'BBRI');
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byKey(const ValueKey('idea-stock-mismatch')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('idea-mentioned-BBCA')));
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(stock).controller!.text, 'BBCA');
      expect(find.byKey(const ValueKey('idea-stock-mismatch')), findsNothing);
    });

    testWidgets('idea stock suggestions use the shared suggestion row', (tester) async {
      await _pump(
        tester,
        CommunitySharedBuildersScope(
          builders: CommunitySharedBuilders(
            composerSuggestion: (context, d, fallback) =>
                GestureDetector(onTap: d.onSelect, child: Text('row ${d.title} ${d.subtitle}')),
          ),
          child: const CommunityComposePost(initialAction: CommunityComposerAction.idea),
        ),
        dependencies: _withIndices(
          feed: _IdeaFeed(),
          stockSearch: (query) async => const [StockSuggestion(code: 'BBCA', name: 'Bank Central Asia')],
        ),
      );
      await tester.enterText(find.byKey(const ValueKey('idea-stock')), 'BB');
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump();

      expect(find.text(r'row $BBCA Bank Central Asia'), findsOneWidget);
      await tester.tap(find.text(r'row $BBCA Bank Central Asia'));
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(find.byKey(const ValueKey('idea-stock'))).controller!.text, 'BBCA');
    });

    testWidgets('an index stream never offers ideas', (tester) async {
      await _pump(
        tester,
        const CommunityComposePost(initialStock: 'COMPOSITE', initialAction: CommunityComposerAction.idea),
        dependencies: _withIndices(feed: _IdeaFeed()),
      );

      expect(find.byKey(const ValueKey('compose-add-idea')), findsNothing);
      expect(find.byKey(const ValueKey('idea-editor')), findsNothing);
    });

    testWidgets('the host can turn ideas off for a composer', (tester) async {
      await _pump(tester, const CommunityComposePost(initialStock: 'BBCA', allowIdea: false), feed: _IdeaFeed());

      expect(find.byKey(const ValueKey('compose-add-idea')), findsNothing);
    });

    testWidgets('a stock stream still offers ideas', (tester) async {
      await _pump(
        tester,
        const CommunityComposePost(initialStock: 'BBCA'),
        dependencies: _withIndices(feed: _IdeaFeed()),
      );

      expect(find.byKey(const ValueKey('compose-add-idea')), findsOneWidget);
    });

    testWidgets('with an idea the sentiment row only offers the two directions', (tester) async {
      await _pump(tester, const CommunityComposePost(initialAction: CommunityComposerAction.idea), feed: _IdeaFeed());

      expect(find.byKey(const ValueKey('idea-editor')), findsOneWidget);
      expect(find.byKey(const ValueKey('idea-direction-bullish')), findsNothing);
      expect(find.text('Netral'), findsNothing);
      expect(find.text('Bearish'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('idea-remove')));
      await tester.pumpAndSettle();
      expect(find.text('Netral'), findsOneWidget);
    });

    testWidgets('the idea editor can be replaced by the host app', (tester) async {
      CommunityIdeaEditorDetails? seen;
      await _pump(
        tester,
        CommunityFeedBuildersScope(
          builders: CommunityFeedBuilders(
            ideaEditor: (context, d, fallback) {
              seen = d;
              return const Text('custom idea editor');
            },
          ),
          child: const CommunityComposePost(initialAction: CommunityComposerAction.idea),
        ),
        feed: _IdeaFeed(),
      );

      expect(find.text('custom idea editor'), findsOneWidget);
      expect(seen!.horizons.map((h) => h.$1), [5, 20, 60]);
      expect(seen!.stockHint, isNotEmpty);
      seen!.onHorizonChanged(20);
      seen!.onTargetChanged('10510');
      await tester.pumpAndSettle();
      expect(seen!.idea.horizonDays, 20);
      expect(seen!.targetError, 'Harga harus kelipatan 25 sesuai fraksi harga BEI.');
    });

    testWidgets('code search offers stocks only, never indices', (tester) async {
      final queries = <String>[];
      await _pump(
        tester,
        const CommunityComposePost(),
        dependencies: _withIndices(
          feed: _IdeaFeed(),
          stockSearch: (query) async {
            queries.add(query);
            return const [
              StockSuggestion(code: 'BBCA', name: 'Bank Central Asia'),
              StockSuggestion(code: 'COMPOSITE', name: 'IHSG'),
              StockSuggestion(code: 'IDX30', name: 'Indeks IDX30', kind: MarketInstrumentKind.stockIndex),
              StockSuggestion(code: 'BBRI', name: 'Bank Rakyat Indonesia'),
            ];
          },
        ),
      );
      await tester.tap(find.byKey(const ValueKey('compose-add-idea')));
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const ValueKey('idea-stock')), 'BB');
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump();

      expect(queries, ['BB']);
      expect(find.byKey(const ValueKey('idea-stock-BBCA')), findsOneWidget);
      expect(find.byKey(const ValueKey('idea-stock-BBRI')), findsOneWidget);
      expect(find.byKey(const ValueKey('idea-stock-COMPOSITE')), findsNothing);
      expect(find.byKey(const ValueKey('idea-stock-IDX30')), findsNothing);

      await tester.tap(find.byKey(const ValueKey('idea-stock-BBRI')));
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(find.byKey(const ValueKey('idea-stock'))).controller!.text, 'BBRI');
      expect(find.byKey(const ValueKey('idea-stock-BBCA')), findsNothing);
    });

    testWidgets('an index typed by hand is flagged and not posted', (tester) async {
      final feed = _IdeaFeed();
      await _pump(tester, const CommunityComposePost(), dependencies: _withIndices(feed: feed));
      await tester.enterText(find.byType(CommunityComposerField), r'Pantau $IHSG dan $BBCA');
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('compose-add-idea')));
      await tester.pumpAndSettle();

      expect(tester.widget<TextField>(find.byKey(const ValueKey('idea-stock'))).controller!.text, 'BBCA');

      await tester.enterText(find.byKey(const ValueKey('idea-stock')), 'jci');
      await tester.pump();
      expect(find.text('Jejak ide hanya untuk saham, bukan indeks.'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Kirim'));
      await tester.pumpAndSettle();
      expect(feed.created, isEmpty);
    });

    testWidgets('offers the idea tool only when the server allows it', (tester) async {
      await _pump(tester, const CommunityComposePost(), feed: _IdeaFeed());
      expect(find.byKey(const ValueKey('compose-add-idea')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('compose-add-idea')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('idea-editor')), findsOneWidget);
      expect(find.text('Catatan pengguna, bukan rekomendasi investasi'), findsOneWidget);

      await tester.enterText(find.byKey(const ValueKey('idea-target')), '10510');
      await tester.pump();
      expect(find.text('Harga harus kelipatan 25 sesuai fraksi harga BEI.'), findsOneWidget);
    });

    testWidgets('hides the idea tool when the account cannot create ideas', (tester) async {
      await _pump(
        tester,
        const CommunityComposePost(),
        feed: _IdeaFeed(config: const IdeaConfig(enabled: true, horizons: [5])),
      );
      expect(find.byKey(const ValueKey('compose-add-idea')), findsNothing);
    });
  });

  group('idea card', () {
    Post post(Map<String, dynamic> idea) => FeedPostModel.fromJson({...feedRow('p-1'), 'idea': idea}).toEntity();

    testWidgets('a running idea shows its levels, progress and the label', (tester) async {
      await _pump(
        tester,
        PostCard(post: post(_ideaJson()), onLike: () {}),
        feed: _IdeaFeed(),
      );

      expect(find.byType(PostIdeaCard), findsOneWidget);
      expect(find.text('Berjalan'), findsOneWidget);
      expect(find.textContaining('10.500'), findsOneWidget);
      expect(find.textContaining('+3,06%'), findsOneWidget);
      expect(find.textContaining('Hari 4 dari 20'), findsOneWidget);
      expect(find.text('Catatan pengguna, bukan rekomendasi investasi'), findsOneWidget);
      expect(find.byKey(const ValueKey('post-idea-followers')), findsNothing);
    });

    testWidgets('following updates the card', (tester) async {
      final feed = _IdeaFeed();
      await _pump(
        tester,
        PostIdeaCard(postId: 'p-1', idea: parseIdea(_ideaJson())!),
        feed: feed,
      );

      await tester.tap(find.byKey(const ValueKey('post-idea-follow')));
      await tester.pumpAndSettle();

      expect(feed.follows, [('p-1', true)]);
      expect(find.text('Mengikuti ide'), findsOneWidget);
    });

    testWidgets('the author sees followers and can close after confirming', (tester) async {
      final feed = _IdeaFeed();
      await _pump(
        tester,
        PostIdeaCard(postId: 'p-1', idea: parseIdea(_ideaJson(author: true))!),
        feed: feed,
      );

      expect(find.text('3 pengikut'), findsOneWidget);
      expect(find.byKey(const ValueKey('post-idea-follow')), findsNothing);
      await tester.tap(find.byKey(const ValueKey('post-idea-close')));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Tutup ide'));
      await tester.pumpAndSettle();

      expect(feed.closes, ['p-1']);
      expect(find.text('Ditutup pada harga penutupan hari bursa berikutnya.'), findsOneWidget);
      expect(find.byKey(const ValueKey('post-idea-close')), findsNothing);
    });

    testWidgets('the host app can draw the idea card and use its actions', (tester) async {
      final feed = _IdeaFeed();
      CommunityIdeaCardDetails? shown;
      await _pump(
        tester,
        CommunityFeedBuildersScope(
          builders: CommunityFeedBuilders(
            ideaCard: (context, d, fallback) {
              shown = d;
              return Column(
                children: [
                  Text('host:${d.idea.stockCode}:${d.idea.isFollowing}'),
                  if (d.onToggleFollow case final follow?)
                    TextButton(key: const ValueKey('host-idea-follow'), onPressed: follow, child: const Text('f')),
                ],
              );
            },
          ),
          child: PostIdeaCard(postId: 'p-1', idea: parseIdea(_ideaJson())!),
        ),
        feed: feed,
      );

      expect(find.byKey(const ValueKey('post-idea-follow')), findsNothing);
      expect(find.text('host:BBCA:false'), findsOneWidget);
      expect(shown?.postId, 'p-1');
      expect(shown?.onClose, isNull);

      await tester.tap(find.byKey(const ValueKey('host-idea-follow')));
      await tester.pumpAndSettle();
      expect(feed.follows, [('p-1', true)]);
      expect(find.text('host:BBCA:true'), findsOneWidget);
    });

    testWidgets('finished and void ideas show the result or the reason', (tester) async {
      await _pump(
        tester,
        PostIdeaCard(
          postId: 'p-1',
          idea: parseIdea(_ideaJson(status: 'target_hit'))!,
        ),
      );
      expect(find.text('Target tercapai'), findsOneWidget);
      expect(find.textContaining('+7,14%'), findsOneWidget);

      await _pump(
        tester,
        PostIdeaCard(
          postId: 'p-1',
          idea: parseIdea(_ideaJson(status: 'void'))!,
        ),
      );
      expect(find.text('Tidak dinilai'), findsOneWidget);
      expect(find.textContaining('aksi korporasi'), findsOneWidget);
    });
  });

  test('CommunityIdeas caches whether ideas can be created', () async {
    final feed = _IdeaFeed();
    final ideas = CommunityIdeas(feed);
    var changes = 0;
    ideas.addListener(() => changes++);
    expect(ideas.available, isFalse);
    await ideas.load();
    expect(ideas.available, isTrue);
    expect(changes, 1);
    expect(CommunityIdeas.forSource(FakeFeedRepository()).available, isFalse);
  });

  test('notifications and errors have idea texts', () {
    final l10n = lookupCommunityLocalizations(const Locale('id'));
    expect(notificationTypeLabel(l10n, 'idea'), 'Jejak ide');
    expect(l10n.notifIdeasFinished(3), '3 ide selesai dinilai');
    expect(
      l10n.errorMessage(const CommunityException(CommunityErrorKind.rateLimited, code: 'idea_limit')),
      'Batas ide aktif Anda sudah tercapai.',
    );
  });
}
