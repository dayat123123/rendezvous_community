import 'package:rendezvous_community/src/core/error/community_exception.dart';
import 'package:rendezvous_community/src/core/network/json_values.dart';
import 'package:rendezvous_community/src/core/network/social_remote_data_source.dart';
import 'package:rendezvous_community/src/core/paging/paged.dart';
import 'package:rendezvous_community/src/features/price_alerts/data/price_alert_json.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/entities/price_alert.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/repositories/price_alert_repository.dart';

class PriceAlertRepositoryImpl implements PriceAlertRepository {
  PriceAlertRepositoryImpl(this._api);

  final SocialRemoteDataSource _api;

  @override
  Future<PriceAlertConfig> config() async => parsePriceAlertConfig(await _api.rpcValue('price_alert_config'));

  @override
  Future<PriceAlertQuote?> quote(String stockCode) async =>
      parsePriceAlertQuote(await _api.rpcValue('price_alert_quote', {'p_code': stockCode.trim().toUpperCase()}));

  @override
  Future<PriceAlert> create(PriceAlertDraft draft) async =>
      _alert(await _api.rpcValue('create_price_alert', {'p_alert': draft.toJson()}));

  @override
  Future<PriceAlert> update(String id, PriceAlertDraft draft) async =>
      _alert(await _api.rpcValue('update_price_alert', {'p_id': id, 'p_alert': draft.toJson()}));

  @override
  Future<void> delete(String id) async {
    await _api.rpcValue('delete_price_alert', {'p_id': id});
  }

  @override
  Future<Paged<PriceAlert>> alerts({
    PriceAlertListFilter filter = PriceAlertListFilter.active,
    String? stockCode,
    String? cursor,
    int limit = 50,
  }) async {
    final code = stockCode?.trim().toUpperCase();
    final json = jsonMap(
      await _api.rpcValue('my_price_alerts', {
        'p_status': filter.name,
        'p_stock': code == null || code.isEmpty ? null : code,
        'p_cursor': cursor,
        'p_limit': limit,
      }),
    );
    final next = json['next_cursor'];
    return Paged([
      for (final item in jsonList(json['items'])) ?parsePriceAlert(item),
    ], nextCursor: next is String && next.isNotEmpty ? next : null);
  }

  PriceAlert _alert(Object? json) =>
      parsePriceAlert(json) ??
      (throw const CommunityException(CommunityErrorKind.notFound, code: 'price_alert_not_found'));
}
