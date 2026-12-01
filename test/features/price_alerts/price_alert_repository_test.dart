import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/features/price_alerts/data/repositories/price_alert_repository_impl.dart';

import '../../support/mock_api.dart';
import '../../support/price_alert_fakes.dart';

void main() {
  late MockApi api;
  late PriceAlertRepositoryImpl repository;

  setUp(() {
    api = mockApi();
    repository = PriceAlertRepositoryImpl(api);
  });

  test('config maps limits, expiry choices, exclusions, and counts', () async {
    when(() => api.rpcValue('price_alert_config', {})).thenAnswer(
      (_) async => {
        'enabled': true,
        'max_active': 20,
        'max_per_stock': 5,
        'max_stocks': 10,
        'expiry_days': [7, 30, 90],
        'default_expiry': 30,
        'excluded': ['goto', 'BUKA'],
        'active_count': 4,
        'stock_count': 2,
        'can_create': true,
      },
    );

    final config = await repository.config();

    expect(config.available, isTrue);
    expect(config.maxActive, 20);
    expect(config.maxPerStock, 5);
    expect(config.maxStocks, 10);
    expect(config.expiryDays, [7, 30, 90]);
    expect(config.initialExpiry, 30);
    expect(config.excludes(' goto '), isTrue);
    expect(config.excludes('BBCA'), isFalse);
    expect(config.activeCount, 4);
    expect(config.stockCount, 2);
    expect(config.atLimit, isFalse);
  });

  test('a disabled or malformed config is unavailable', () async {
    when(() => api.rpcValue('price_alert_config', {})).thenAnswer((_) async => null);
    expect((await repository.config()).available, isFalse);

    when(() => api.rpcValue('price_alert_config', {})).thenAnswer(
      (_) async => {
        'enabled': false,
        'can_create': false,
        'expiry_days': [30],
      },
    );
    expect((await repository.config()).available, isFalse);
  });

  test('quote maps decimal numbers and both sources', () async {
    when(() => api.rpcValue('price_alert_quote', {'p_code': 'BBCA'})).thenAnswer((_) async => quoteJson());
    when(
      () => api.rpcValue('price_alert_quote', {'p_code': 'TLKM'}),
    ).thenAnswer((_) async => quoteJson(code: 'TLKM', last: 2950.00, source: 'daily', changePct: -0.67));

    final intraday = (await repository.quote(' bbca '))!;
    expect(intraday.code, 'BBCA');
    expect(intraday.last, 10500);
    expect(intraday.high, 10600);
    expect(intraday.low, 10400);
    expect(intraday.prevClose, 10375);
    expect(intraday.changePct, 1.2);
    expect(intraday.tradeDate, DateTime(2026, 11, 30));
    expect(intraday.asOf, DateTime.utc(2026, 11, 30, 3, 15));
    expect(intraday.isDaily, isFalse);

    final daily = (await repository.quote('TLKM'))!;
    expect(daily.isDaily, isTrue);
    expect(daily.asOf, isNull);
    expect(daily.last, 2950);
    expect(daily.changePct, -0.67);
  });

  test('an unknown price comes back as a null quote', () async {
    when(() => api.rpcValue('price_alert_quote', {'p_code': 'NEWCO'})).thenAnswer((_) async => null);
    expect(await repository.quote('NEWCO'), isNull);
  });

  test('my alerts maps every field, a null quote, and the next cursor', () async {
    when(
      () =>
          api.rpcValue('my_price_alerts', {'p_status': 'history', 'p_stock': 'BBCA', 'p_cursor': 'c1', 'p_limit': 20}),
    ).thenAnswer(
      (_) async => {
        'items': [
          alertJson(
            id: 'a-1',
            kind: 'day_change',
            status: 'triggered',
            targetPrice: null,
            percent: 5.0,
            direction: 'both',
            withQuote: false,
            triggeredPrice: 10500.00,
            triggeredChange: 5.0,
            triggeredDirection: 'up',
          ),
          alertJson(
            id: 'a-2',
            kind: 'ref_change',
            status: 'void',
            targetPrice: null,
            percent: 10.0,
            direction: 'down',
            refPrice: 9000.00,
            refChange: 4.22,
            voidReason: 'corporate_action',
            note: 'beli di 9.000',
          ),
          {'id': 'broken'},
        ],
        'next_cursor': 'c2',
      },
    );

    final page = await repository.alerts(
      filter: PriceAlertListFilter.history,
      stockCode: 'bbca',
      cursor: 'c1',
      limit: 20,
    );

    expect(page.nextCursor, 'c2');
    expect(page.items.map((a) => a.id), ['a-1', 'a-2']);
    final triggered = page.items.first;
    expect(triggered.kind, PriceAlertKind.dayChange);
    expect(triggered.status, PriceAlertStatus.triggered);
    expect(triggered.isActive, isFalse);
    expect(triggered.percent, 5);
    expect(triggered.direction, PriceAlertDirection.both);
    expect(triggered.targetPrice, isNull);
    expect(triggered.quote, isNull);
    expect(triggered.triggeredPrice, 10500);
    expect(triggered.triggeredBase, 10000);
    expect(triggered.triggeredChange, 5);
    expect(triggered.triggeredDirection, PriceAlertDirection.up);
    expect(triggered.triggeredAsOf, DateTime.utc(2026, 11, 30, 3, 15));
    expect(triggered.expiryDays, 30);
    final voided = page.items.last;
    expect(voided.status, PriceAlertStatus.voided);
    expect(voided.voidReason, 'corporate_action');
    expect(voided.refPrice, 9000);
    expect(voided.refChange, 4.22);
    expect(voided.note, 'beli di 9.000');
    expect(voided.quote?.last, 10500);
  });

  test('the last page has no cursor and the default filter is active', () async {
    when(
      () => api.rpcValue('my_price_alerts', {'p_status': 'active', 'p_stock': null, 'p_cursor': null, 'p_limit': 50}),
    ).thenAnswer((_) async => {'items': [], 'next_cursor': null});

    final page = await repository.alerts();

    expect(page.items, isEmpty);
    expect(page.hasMore, isFalse);
  });

  test('create sends only the fields of the chosen kind', () async {
    when(() => api.rpcValue('create_price_alert', any())).thenAnswer(
      (_) async => alertJson(kind: 'ref_change', targetPrice: null, percent: 2.5, direction: 'up', refPrice: 9000),
    );

    final alert = await repository.create(
      const PriceAlertDraft(
        stockCode: ' bbca ',
        kind: PriceAlertKind.refChange,
        targetPrice: 10500,
        percent: 2.5000000001,
        direction: PriceAlertDirection.up,
        refPrice: 9000,
        expiryDays: 30,
        note: '  beli  ',
      ),
    );

    expect(alert.kind, PriceAlertKind.refChange);
    final params = verify(() => api.rpcValue('create_price_alert', captureAny())).captured.single;
    expect(params, {
      'p_alert': {
        'stock_code': 'BBCA',
        'kind': 'ref_change',
        'percent': 2.5,
        'direction': 'up',
        'ref_price': 9000,
        'expiry_days': 30,
        'note': 'beli',
      },
    });
  });

  test('a price target leaves out percent and direction, and a blank ref is left to the server', () {
    const above = PriceAlertDraft(stockCode: 'BBCA', targetPrice: 10500, percent: 5, expiryDays: 7);
    expect(above.toJson(), {'stock_code': 'BBCA', 'kind': 'price_above', 'target_price': 10500, 'expiry_days': 7});

    const ref = PriceAlertDraft(stockCode: 'BBCA', kind: PriceAlertKind.refChange, percent: 10);
    expect(ref.toJson(), {'stock_code': 'BBCA', 'kind': 'ref_change', 'percent': 10.0, 'direction': 'both'});
  });

  test('update and delete call the server with the alert id', () async {
    when(() => api.rpcValue('update_price_alert', any())).thenAnswer((_) async => alertJson(id: 'a-9'));
    when(
      () => api.rpcValue('delete_price_alert', {'p_id': 'a-9'}),
    ).thenAnswer((_) async => {'id': 'a-9', 'deleted': true});

    final alert = await repository.update(
      'a-9',
      const PriceAlertDraft(stockCode: 'BBCA', kind: PriceAlertKind.priceBelow, targetPrice: 9800),
    );
    await repository.delete('a-9');

    expect(alert.id, 'a-9');
    final params = verify(() => api.rpcValue('update_price_alert', captureAny())).captured.single;
    expect(params, {
      'p_id': 'a-9',
      'p_alert': {'stock_code': 'BBCA', 'kind': 'price_below', 'target_price': 9800},
    });
    verify(() => api.rpcValue('delete_price_alert', {'p_id': 'a-9'})).called(1);
  });

  test('an unreadable alert response is reported as not found', () async {
    when(() => api.rpcValue('create_price_alert', any())).thenAnswer((_) async => {'id': 'x'});
    await expectLater(
      repository.create(const PriceAlertDraft(stockCode: 'BBCA', targetPrice: 10500)),
      throwsA(isA<CommunityException>().having((e) => e.code, 'code', 'price_alert_not_found')),
    );
  });

  group('draft validation matches the server rules', () {
    PriceAlertDraftProblem? problem(PriceAlertDraft draft) => draft.problem;

    test('prices follow the IDX tick size', () {
      expect(problem(const PriceAlertDraft(stockCode: 'BBCA', targetPrice: 10500)), isNull);
      expect(problem(const PriceAlertDraft(stockCode: 'BBCA', targetPrice: 10510)), PriceAlertDraftProblem.targetPrice);
      expect(problem(const PriceAlertDraft(stockCode: 'BBCA', targetPrice: 199)), isNull);
      expect(problem(const PriceAlertDraft(stockCode: 'BBCA', targetPrice: 201)), PriceAlertDraftProblem.targetPrice);
      expect(problem(const PriceAlertDraft(stockCode: 'BBCA', targetPrice: 1995)), isNull);
      expect(problem(const PriceAlertDraft(stockCode: 'BBCA', targetPrice: 4990)), isNull);
      expect(problem(const PriceAlertDraft(stockCode: 'BBCA', targetPrice: 4995)), PriceAlertDraftProblem.targetPrice);
      expect(problem(const PriceAlertDraft(stockCode: 'BBCA')), PriceAlertDraftProblem.targetPrice);
      expect(
        problem(const PriceAlertDraft(stockCode: 'BBCA', targetPrice: 100000000)),
        PriceAlertDraftProblem.targetPrice,
      );
      expect(
        problem(const PriceAlertDraft(stockCode: 'BBCA', kind: PriceAlertKind.refChange, percent: 5, refPrice: 9010)),
        PriceAlertDraftProblem.refPrice,
      );
    });

    test('percent is 0.5 to 100 with one decimal', () {
      PriceAlertDraftProblem? day(double? percent) =>
          problem(PriceAlertDraft(stockCode: 'BBCA', kind: PriceAlertKind.dayChange, percent: percent));
      expect(day(0.5), isNull);
      expect(day(2.5), isNull);
      expect(day(100), isNull);
      expect(day(0.4), PriceAlertDraftProblem.percent);
      expect(day(2.55), PriceAlertDraftProblem.percent);
      expect(day(100.5), PriceAlertDraftProblem.percent);
      expect(day(null), PriceAlertDraftProblem.percent);
    });

    test('stock code and note length', () {
      expect(problem(const PriceAlertDraft(stockCode: 'b', targetPrice: 100)), PriceAlertDraftProblem.stock);
      expect(problem(PriceAlertDraft(stockCode: 'BBCA', targetPrice: 100, note: 'x' * 120)), isNull);
      expect(
        problem(PriceAlertDraft(stockCode: 'BBCA', targetPrice: 100, note: 'x' * 121)),
        PriceAlertDraftProblem.note,
      );
    });
  });
}
