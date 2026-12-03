import 'package:logging/logging.dart';
import 'package:rendezvous_community/src/core/error/community_exception.dart';
import 'package:rendezvous_community/src/core/logging/community_logger.dart';
import 'package:rendezvous_community/src/core/network/social_remote_data_source.dart';
import 'package:rendezvous_community/src/features/stocks/domain/repositories/stock_watch_settings.dart';

class StockWatchSettingsImpl implements StockWatchSettings {
  StockWatchSettingsImpl(this._api);

  final SocialRemoteDataSource _api;

  @override
  Future<bool?> watchlistAutoWatch() async {
    try {
      return _enabled(await _api.rpcValue('get_watchlist_auto_watch'));
    } on CommunityException catch (e) {
      if (e.code != 'PGRST202') rethrow;
      CommunityLoggers.feed.event(
        Level.INFO,
        'Server has no watchlist auto watch setting yet',
        fields: {'code': e.code},
      );
      return null;
    }
  }

  @override
  Future<bool> setWatchlistAutoWatch(bool enabled) async =>
      _enabled(await _api.rpcValue('set_watchlist_auto_watch', {'p_enabled': enabled}));

  static bool _enabled(Object? value) => value is Map && value['enabled'] == true;
}
