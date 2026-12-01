import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/features/price_alerts/data/price_alert_json.dart';

import '../../support/fakes.dart';
import '../../support/price_alert_fakes.dart';

Future<FakePriceAlertRepository> _pumpForm(
  WidgetTester tester, {
  FakePriceAlertRepository? repository,
  PriceAlert? alert,
}) async {
  final repo = repository ?? FakePriceAlertRepository();
  await pumpPriceAlertApp(
    tester,
    SingleChildScrollView(
      child: PriceAlertForm(repository: repo, stockCode: 'BBCA', alert: alert, onSaved: (_) {}),
    ),
  );
  await tester.pumpAndSettle();
  return repo;
}

FilledButton _save(WidgetTester tester) => tester.widget<FilledButton>(find.byKey(const ValueKey('price-alert-save')));

class _EmptyFeed extends FakeFeedRepository {
  @override
  Future<Paged<Post>> getFeed(FeedScope scope, {String? cursor, int limit = 20}) async => const Paged.empty();
}

class _Stocks implements StockRepository {
  @override
  Future<Stock?> getStock(String code) async => Stock(code: code.toUpperCase(), watcherCount: 2);

  @override
  Future<void> watch(String code) async {}

  @override
  Future<void> unwatch(String code) async {}
}

void main() {
  group('form', () {
    testWidgets('shows the quote, the quota, and the default expiry', (tester) async {
      await _pumpForm(tester);

      expect(find.text(r'Pasang alert $BBCA'), findsOneWidget);
      expect(find.text('Harga terakhir  10.500 (+1,2%)'), findsOneWidget);
      expect(find.text('3 dari 20 alert aktif'), findsOneWidget);
      final expiry = tester.widget<ChoiceChip>(find.byKey(const ValueKey('price-alert-expiry-30')));
      expect(expiry.selected, isTrue);
      expect(find.text('Harga naik ke'), findsOneWidget);
      expect(find.text('Dari harga acuan'), findsOneWidget);
      expect(_save(tester).onPressed, isNull);
    });

    testWidgets('daily data is labelled as the closing price', (tester) async {
      final repository = FakePriceAlertRepository()
        ..quoteValue = parsePriceAlertQuote(quoteJson(source: 'daily', changePct: -0.5));
      await _pumpForm(tester, repository: repository);

      expect(find.textContaining('Harga penutupan  10.500 (-0,5%)'), findsOneWidget);
    });

    testWidgets('target prices must follow the tick size before saving', (tester) async {
      final saved = <PriceAlert>[];
      final repository = FakePriceAlertRepository();
      await pumpPriceAlertApp(
        tester,
        SingleChildScrollView(
          child: PriceAlertForm(repository: repository, stockCode: 'BBCA', onSaved: saved.add),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const ValueKey('price-alert-target')), '10510');
      await tester.pump();
      expect(find.text('Harga harus kelipatan 25 sesuai fraksi harga BEI.'), findsOneWidget);
      expect(_save(tester).onPressed, isNull);

      await tester.enterText(find.byKey(const ValueKey('price-alert-target')), '10750');
      await tester.pump();
      expect(find.text('Harga harus kelipatan 25 sesuai fraksi harga BEI.'), findsNothing);
      expect(find.text('Kelipatan 25'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('price-alert-save')));
      await tester.pumpAndSettle();

      expect(repository.created.single.targetPrice, 10750);
      expect(saved.single.stockCode, 'BBCA');
    });

    testWidgets('percent fields accept a comma and check the range', (tester) async {
      final repository = await _pumpForm(tester);

      await tester.tap(find.byKey(const ValueKey('price-alert-kind-day_change')));
      await tester.pumpAndSettle();
      expect(find.text('Dibandingkan dengan harga penutupan hari bursa sebelumnya.'), findsOneWidget);

      await tester.enterText(find.byKey(const ValueKey('price-alert-percent')), '0,4');
      await tester.pump();
      expect(find.text('Isi 0,5 sampai 100, paling banyak satu angka desimal.'), findsOneWidget);
      expect(_save(tester).onPressed, isNull);

      await tester.enterText(find.byKey(const ValueKey('price-alert-percent')), '2,5');
      await tester.tap(find.byKey(const ValueKey('price-alert-direction-down')));
      await tester.pump();
      expect(find.text('Isi 0,5 sampai 100, paling banyak satu angka desimal.'), findsNothing);

      await tester.tap(find.byKey(const ValueKey('price-alert-save')));
      await tester.pumpAndSettle();

      expect(repository.created.single.toJson(), {
        'stock_code': 'BBCA',
        'kind': 'day_change',
        'percent': 2.5,
        'direction': 'down',
        'expiry_days': 30,
      });
    });

    testWidgets('the reference price starts at the current price and stays editable', (tester) async {
      final repository = await _pumpForm(tester);

      await tester.tap(find.byKey(const ValueKey('price-alert-kind-ref_change')));
      await tester.pumpAndSettle();

      final ref = tester.widget<TextField>(find.byKey(const ValueKey('price-alert-ref')));
      expect(ref.controller!.text, '10500');
      expect(find.text('Misalnya harga beli Anda'), findsOneWidget);

      await tester.enterText(find.byKey(const ValueKey('price-alert-ref')), '9000');
      await tester.enterText(find.byKey(const ValueKey('price-alert-percent')), '10');
      await tester.tap(find.byKey(const ValueKey('price-alert-expiry-90')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('price-alert-save')));
      await tester.pumpAndSettle();

      expect(repository.created.single.toJson(), {
        'stock_code': 'BBCA',
        'kind': 'ref_change',
        'percent': 10.0,
        'direction': 'both',
        'ref_price': 9000,
        'expiry_days': 90,
      });
    });

    testWidgets('a full quota explains why saving is off', (tester) async {
      await _pumpForm(tester, repository: FakePriceAlertRepository(configValue: alertConfig.copyWith(activeCount: 20)));

      await tester.enterText(find.byKey(const ValueKey('price-alert-target')), '10750');
      await tester.pump();

      expect(
        find.text('Anda sudah punya 20 alert aktif. Hapus alert lain dulu untuk memasang yang baru.'),
        findsOneWidget,
      );
      expect(_save(tester).onPressed, isNull);
    });

    testWidgets('the server message for an already met condition is shown in the form', (tester) async {
      final repository = FakePriceAlertRepository()
        ..saveError = const CommunityException(
          CommunityErrorKind.invalidInput,
          code: 'alert_already_met',
          message: r'Harga $BBCA sekarang 10.500, kondisi alert sudah terpenuhi',
        );
      await _pumpForm(tester, repository: repository);

      await tester.enterText(find.byKey(const ValueKey('price-alert-target')), '10500');
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('price-alert-save')));
      await tester.pumpAndSettle();

      expect(find.text(r'Harga $BBCA sekarang 10.500, kondisi alert sudah terpenuhi'), findsOneWidget);
    });

    testWidgets('editing fills the fields from the alert', (tester) async {
      final alert = alertFrom(
        alertJson(kind: 'day_change', targetPrice: null, percent: 7.5, direction: 'up', note: 'pantau'),
      );
      await _pumpForm(tester, alert: alert);

      expect(find.text(r'Ubah alert $BBCA'), findsOneWidget);
      expect(tester.widget<TextField>(find.byKey(const ValueKey('price-alert-percent'))).controller!.text, '7,5');
      expect(tester.widget<TextField>(find.byKey(const ValueKey('price-alert-note'))).controller!.text, 'pantau');
      expect(tester.widget<ChoiceChip>(find.byKey(const ValueKey('price-alert-direction-up'))).selected, isTrue);
      expect(find.text('Simpan'), findsOneWidget);
    });
  });

  group('list item', () {
    testWidgets('renders conditions, prices, status, and expiry', (tester) async {
      final alerts = [
        alertFrom(alertJson(id: 'above', quote: quoteJson(last: 10250))),
        alertFrom(
          alertJson(
            id: 'ref',
            kind: 'ref_change',
            targetPrice: null,
            percent: 10,
            direction: 'both',
            refPrice: 9000,
            quote: quoteJson(last: 9380),
            refChange: 4.22,
          ),
        ),
        alertFrom(
          alertJson(
            id: 'day',
            kind: 'day_change',
            status: 'triggered',
            targetPrice: null,
            percent: 5,
            direction: 'both',
            triggeredPrice: 10500,
            triggeredChange: 5.1,
            triggeredDirection: 'up',
            withQuote: false,
          ),
        ),
        alertFrom(
          alertJson(id: 'void', status: 'void', targetPrice: 11000, voidReason: 'corporate_action', withQuote: false),
        ),
        alertFrom(alertJson(id: 'old', kind: 'price_below', targetPrice: 9800, status: 'expired', withQuote: false)),
      ];
      await pumpPriceAlertApp(tester, ListView(children: [for (final alert in alerts) PriceAlertTile(alert: alert)]));

      expect(find.text(r'$BBCA'), findsNWidgets(5));
      expect(find.text('Harga ≥ 10.750'), findsOneWidget);
      expect(find.text('Sekarang 10.250'), findsOneWidget);
      expect(find.textContaining('Berlaku sampai'), findsNWidgets(2));
      expect(find.text('±10% dari acuan 9.000'), findsOneWidget);
      expect(find.text('Sekarang 9.380 · +4,22% sejak acuan'), findsOneWidget);
      expect(find.text('Naik/turun 5% hari ini'), findsOneWidget);
      expect(find.textContaining('Terpicu di 10.500 (+5,1%) · '), findsOneWidget);
      expect(find.text('Harga ≤ 9.800'), findsOneWidget);
      expect(find.textContaining('Berakhir'), findsOneWidget);
      expect(find.text('Dibatalkan karena aksi korporasi mengubah harga acuan bursa.'), findsOneWidget);

      String status(String id) => tester.widget<Text>(find.byKey(ValueKey('price-alert-status-$id'))).data!;
      expect(status('above'), 'Aktif');
      expect(status('day'), 'Terpicu');
      expect(status('old'), 'Kedaluwarsa');
      expect(status('void'), 'Dibatalkan');
    });

    testWidgets('English uses English separators and wording', (tester) async {
      await pumpPriceAlertApp(
        tester,
        PriceAlertTile(
          alert: alertFrom(
            alertJson(
              kind: 'ref_change',
              targetPrice: null,
              percent: 2.5,
              direction: 'down',
              refPrice: 12500,
              quote: quoteJson(last: 12200),
              refChange: -2.4,
            ),
          ),
        ),
        locale: const Locale('en'),
      );

      expect(find.text('−2.5% from reference 12,500'), findsOneWidget);
      expect(find.text('Now 12,200 · -2.4% since reference'), findsOneWidget);
      expect(find.text('Active'), findsOneWidget);
    });
  });

  group('my alerts page', () {
    testWidgets('lists active alerts, deletes with confirmation, and reactivates history', (tester) async {
      final repository = FakePriceAlertRepository(
        alerts: [
          alertFrom(alertJson(id: 'a-1')),
          alertFrom(alertJson(id: 'a-2', code: 'TLKM', targetPrice: 3000)),
          alertFrom(alertJson(id: 'h-1', status: 'expired', targetPrice: 11000)),
        ],
      );
      final features = FakePriceAlertFeatures(repository);
      addTearDown(features.dispose);
      await pumpPriceAlertApp(tester, const CommunityPriceAlertList(), features: features);
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('price-alert-a-1')), findsOneWidget);
      expect(find.byKey(const ValueKey('price-alert-a-2')), findsOneWidget);
      expect(find.byKey(const ValueKey('price-alert-h-1')), findsNothing);

      await tester.tap(find.byKey(const ValueKey('price-alert-delete-a-2')));
      await tester.pumpAndSettle();
      expect(find.text('Hapus alert ini?'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Hapus'));
      await tester.pumpAndSettle();
      expect(repository.deleted, ['a-2']);
      expect(find.byKey(const ValueKey('price-alert-a-2')), findsNothing);

      await tester.tap(find.byKey(const ValueKey('price-alerts-history')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('price-alert-h-1')), findsOneWidget);
      expect(find.byKey(const ValueKey('price-alert-edit-h-1')), findsNothing);

      await tester.tap(find.byKey(const ValueKey('price-alert-reactivate-h-1')));
      await tester.pumpAndSettle();
      expect(repository.updated.single.$1, 'h-1');
      expect(repository.updated.single.$2.targetPrice, 11000);
      expect(find.byKey(const ValueKey('price-alert-h-1')), findsNothing);
      expect(find.text('Alert aktif lagi'), findsOneWidget);
    });

    testWidgets('opening from a stock filters by it until the chip is cleared', (tester) async {
      final repository = FakePriceAlertRepository(
        alerts: [
          alertFrom(alertJson(id: 'a-1')),
          alertFrom(alertJson(id: 'a-2', code: 'TLKM', targetPrice: 3000)),
        ],
      );
      final features = FakePriceAlertFeatures(repository);
      addTearDown(features.dispose);
      await pumpPriceAlertApp(tester, const CommunityPriceAlertList(stockCode: 'bbca'), features: features);
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('price-alert-a-1')), findsOneWidget);
      expect(find.byKey(const ValueKey('price-alert-a-2')), findsNothing);
      expect(find.byKey(const ValueKey('price-alerts-create')), findsOneWidget);
      expect(repository.requests.last, (PriceAlertListFilter.active, 'BBCA', null));

      await tester.tap(
        find.descendant(of: find.byKey(const ValueKey('price-alerts-stock')), matching: find.byType(Icon)).last,
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('price-alert-a-2')), findsOneWidget);
    });

    testWidgets('without the service the page says alerts are unavailable', (tester) async {
      await pumpPriceAlertApp(tester, const CommunityPriceAlertList());
      expect(find.text('Alert harga belum tersedia.'), findsOneWidget);
    });
  });

  group('stock page', () {
    Future<void> pumpStock(WidgetTester tester, PriceAlertConfig config) async {
      final features = FakePriceAlertFeatures(FakePriceAlertRepository(configValue: config));
      addTearDown(features.dispose);
      await pumpPriceAlertApp(
        tester,
        const CommunityStockFeed(stockCode: 'BBCA'),
        features: features,
        dependencies: FakeDependencies(feed: _EmptyFeed(), stocks: _Stocks()),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('shows Pasang alert when the server enables it and opens the form', (tester) async {
      await pumpStock(tester, alertConfig);

      final action = find.byKey(const ValueKey('stock-price-alert'));
      expect(action, findsOneWidget);
      expect(tester.widget<IconButton>(action).tooltip, 'Pasang alert');

      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('price-alert-form')), findsOneWidget);
      expect(find.text(r'Pasang alert $BBCA'), findsOneWidget);
    });

    testWidgets('hides the action while the feature is off', (tester) async {
      await pumpStock(tester, alertConfig.copyWith(enabled: false));
      expect(find.byKey(const ValueKey('stock-price-alert')), findsNothing);
    });
  });
}
