import 'package:rendezvous_community/src/core/paging/paged.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/entities/price_alert.dart';

abstract interface class PriceAlertRepository {
  Future<PriceAlertConfig> config();

  Future<PriceAlertQuote?> quote(String stockCode);

  Future<PriceAlert> create(PriceAlertDraft draft);

  Future<PriceAlert> update(String id, PriceAlertDraft draft);

  Future<void> delete(String id);

  Future<Paged<PriceAlert>> alerts({
    PriceAlertListFilter filter = PriceAlertListFilter.active,
    String? stockCode,
    String? cursor,
    int limit = 50,
  });
}
