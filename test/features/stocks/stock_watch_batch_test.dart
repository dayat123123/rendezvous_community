import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/features/stocks/data/repositories/stock_repository_impl.dart';
import 'package:rendezvous_community/src/features/stocks/data/repositories/stock_watch_settings_impl.dart';

import '../../support/mock_api.dart';

class _PlainStocks implements StockRepository {
  final watched = <String>[];
  final unwatched = <String>[];

  @override
  Future<Stock?> getStock(String code) async => null;

  @override
  Future<void> watch(String code) async => watched.add(code);

  @override
  Future<void> unwatch(String code) async => unwatched.add(code);
}

List<Map<String, Object?>> _rows(Invocation invocation) =>
    (invocation.positionalArguments[1] as List).cast<Map<String, Object?>>();

void main() {
  late MockApi api;
  late StockRepositoryImpl repo;
  final inserted = <List<Map<String, Object?>>>[];

  setUp(() {
    inserted.clear();
    api = mockApi();
    repo = StockRepositoryImpl(api);
    when(() => api.insertManyIgnoringDuplicates(any(), any(), onConflict: any(named: 'onConflict'))).thenAnswer((
      invocation,
    ) async {
      inserted.add(_rows(invocation));
    });
    when(
      () => api.deleteWhereIn(
        any(),
        match: any(named: 'match'),
        column: any(named: 'column'),
        values: any(named: 'values'),
      ),
    ).thenAnswer((_) async {});
    when(() => api.insert(any(), any())).thenAnswer((_) async {});
  });

  test('stockWatchCodes trims, upper-cases, drops malformed codes and keeps the first of duplicates', () {
    expect(stockWatchCodes([' bbca ', 'TLKM', 'bbca', '', '1X', 'B', 'BBCA-W', 'goto']), [
      'BBCA',
      'TLKM',
      'BBCA-W',
      'GOTO',
    ]);
  });

  test('watchMany inserts every code in one request and ignores rows the user already watches', () async {
    await repo.watchMany(['bbca', 'TLKM', 'BBCA']);

    verify(() => api.insertManyIgnoringDuplicates('stock_watchers', any(), onConflict: 'user_id,stock_code')).called(1);
    expect(inserted.single, [
      {'user_id': 'u-1', 'stock_code': 'BBCA'},
      {'user_id': 'u-1', 'stock_code': 'TLKM'},
    ]);
  });

  test('watchMany sends large lists in batches of 100', () async {
    final codes = [for (var i = 0; i < 250; i++) 'S$i'];

    await repo.watchMany(codes);

    expect(inserted.map((rows) => rows.length), [100, 100, 50]);
  });

  test('watchMany with nothing valid makes no request', () async {
    await repo.watchMany(['', '1X']);

    verifyNever(() => api.requireUserId());
    verifyNever(() => api.insertManyIgnoringDuplicates(any(), any(), onConflict: any(named: 'onConflict')));
  });

  test('an invalid code in a batch falls back to one insert per code and skips the invalid one', () async {
    when(
      () => api.insertManyIgnoringDuplicates(any(), any(), onConflict: any(named: 'onConflict')),
    ).thenThrow(const CommunityException(CommunityErrorKind.invalidInput, code: '23514'));
    when(
      () => api.insert('stock_watchers', {'user_id': 'u-1', 'stock_code': 'ZZZZ'}),
    ).thenThrow(const CommunityException(CommunityErrorKind.invalidInput, code: '23514'));
    when(
      () => api.insert('stock_watchers', {'user_id': 'u-1', 'stock_code': 'TLKM'}),
    ).thenThrow(const CommunityException(CommunityErrorKind.invalidInput, code: '23505'));

    await repo.watchMany(['BBCA', 'ZZZZ', 'TLKM']);

    verify(() => api.insert('stock_watchers', {'user_id': 'u-1', 'stock_code': 'BBCA'})).called(1);
    verify(() => api.insert('stock_watchers', {'user_id': 'u-1', 'stock_code': 'ZZZZ'})).called(1);
    verify(() => api.insert('stock_watchers', {'user_id': 'u-1', 'stock_code': 'TLKM'})).called(1);
  });

  test('other batch failures reach the caller', () async {
    when(
      () => api.insertManyIgnoringDuplicates(any(), any(), onConflict: any(named: 'onConflict')),
    ).thenThrow(const CommunityException(CommunityErrorKind.network));

    await expectLater(repo.watchMany(['BBCA']), throwsA(isA<CommunityException>()));
    verifyNever(() => api.insert(any(), any()));
  });

  test('unwatchMany deletes the codes for the current user in batches of 100', () async {
    final codes = [for (var i = 0; i < 150; i++) 'S$i'];

    await repo.unwatchMany([' bbca ', ...codes]);

    final calls = verify(
      () => api.deleteWhereIn(
        'stock_watchers',
        match: {'user_id': 'u-1'},
        column: 'stock_code',
        values: captureAny(named: 'values'),
      ),
    ).captured;
    expect(calls.map((values) => (values as List).length), [100, 51]);
    expect((calls.first as List).first, 'BBCA');
  });

  test('a repository without batch support watches and unwatches code by code', () async {
    final StockRepository stocks = _PlainStocks();

    await stocks.watchMany(['bbca', 'TLKM', '1X']);
    await stocks.unwatchMany(['tlkm']);

    expect((stocks as _PlainStocks).watched, ['BBCA', 'TLKM']);
    expect(stocks.unwatched, ['TLKM']);
  });

  group('watchlist auto watch setting', () {
    late StockWatchSettingsImpl settings;

    setUp(() => settings = StockWatchSettingsImpl(api));

    test('reads the saved value and treats a missing row as off', () async {
      when(() => api.rpcValue('get_watchlist_auto_watch')).thenAnswer((_) async => {'enabled': true});
      expect(await settings.watchlistAutoWatch(), isTrue);

      when(() => api.rpcValue('get_watchlist_auto_watch')).thenAnswer((_) async => null);
      expect(await settings.watchlistAutoWatch(), isFalse);
    });

    test('a server without the setting yet reports it as unsupported', () async {
      when(
        () => api.rpcValue('get_watchlist_auto_watch'),
      ).thenThrow(const CommunityException(CommunityErrorKind.notFound, code: 'PGRST202'));

      expect(await settings.watchlistAutoWatch(), isNull);
    });

    test('saving sends the flag and returns what the server stored', () async {
      when(() => api.rpcValue('set_watchlist_auto_watch', any())).thenAnswer((_) async => {'enabled': true});

      expect(await settings.setWatchlistAutoWatch(true), isTrue);
      verify(() => api.rpcValue('set_watchlist_auto_watch', {'p_enabled': true})).called(1);
    });
  });
}
