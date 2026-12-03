import 'package:logging/logging.dart';
import 'package:rendezvous_community/src/core/error/community_exception.dart';
import 'package:rendezvous_community/src/core/logging/community_logger.dart';
import 'package:rendezvous_community/src/core/network/social_remote_data_source.dart';
import 'package:rendezvous_community/src/features/instruments/data/market_instrument_rows.dart';
import 'package:rendezvous_community/src/features/instruments/domain/entities/market_instrument.dart';
import 'package:rendezvous_community/src/features/instruments/domain/repositories/market_instrument_repository.dart';
import 'package:rendezvous_community/src/features/stocks/data/models/stock_model.dart';
import 'package:rendezvous_community/src/features/stocks/domain/entities/stock.dart';
import 'package:rendezvous_community/src/features/stocks/domain/repositories/stock_repository.dart';

class StockRepositoryImpl implements StockRepository, StockWatchBatch, MarketInstrumentRepository {
  StockRepositoryImpl(this._api);

  static const _table = 'stock_watchers';
  static const _batchSize = 100;

  final SocialRemoteDataSource _api;

  @override
  Future<Stock?> getStock(String code) async {
    final rows = await _api.rpcRows('get_stock', {'p_code': code});
    return rows.isEmpty ? null : StockModel.fromJson(rows.first).toEntity();
  }

  @override
  Future<void> watch(String code) async {
    final me = await _api.requireUserId();
    await _api.insertIgnoringDuplicate(_table, {'user_id': me, 'stock_code': code.toUpperCase()});
  }

  @override
  Future<void> unwatch(String code) async {
    final me = await _api.requireUserId();
    await _api.delete(_table, {'user_id': me, 'stock_code': code.toUpperCase()});
  }

  @override
  Future<void> watchMany(Iterable<String> codes) async {
    final list = stockWatchCodes(codes);
    if (list.isEmpty) return;
    final me = await _api.requireUserId();
    for (final batch in _batches(list)) {
      try {
        await _api.insertManyIgnoringDuplicates(_table, [
          for (final code in batch) {'user_id': me, 'stock_code': code},
        ], onConflict: 'user_id,stock_code');
      } on CommunityException catch (e) {
        if (e.code != _invalidCode) rethrow;
        await _watchEach(me, batch);
      }
    }
  }

  @override
  Future<void> unwatchMany(Iterable<String> codes) async {
    final list = stockWatchCodes(codes);
    if (list.isEmpty) return;
    final me = await _api.requireUserId();
    for (final batch in _batches(list)) {
      await _api.deleteWhereIn(_table, match: {'user_id': me}, column: 'stock_code', values: batch);
    }
  }

  static const _invalidCode = '23514';

  Future<void> _watchEach(String me, List<String> codes) async {
    for (final code in codes) {
      try {
        await _api.insertIgnoringDuplicate(_table, {'user_id': me, 'stock_code': code});
      } on CommunityException catch (e) {
        if (e.code != _invalidCode) rethrow;
        CommunityLoggers.feed.event(Level.INFO, 'Skipped watching an unknown stock code', fields: {'code': code});
      }
    }
  }

  static Iterable<List<String>> _batches(List<String> codes) sync* {
    for (var i = 0; i < codes.length; i += _batchSize) {
      yield codes.sublist(i, i + _batchSize > codes.length ? codes.length : i + _batchSize);
    }
  }

  @override
  Future<List<MarketInstrument>> getMarketInstruments() async {
    try {
      final rows = await _api.rpcRows('get_market_instruments', const {});
      return [for (final row in rows) ?marketInstrumentFromRow(row)];
    } on CommunityException catch (e) {
      if (e.code != 'PGRST202') rethrow;
      CommunityLoggers.feed.event(
        Level.INFO,
        'Server has no market instrument directory yet',
        fields: {'code': e.code},
      );
      return const [];
    }
  }
}
