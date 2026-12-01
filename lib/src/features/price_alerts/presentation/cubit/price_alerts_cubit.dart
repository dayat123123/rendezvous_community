import 'package:rendezvous_community/src/core/paging/paged.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/entities/price_alert.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/repositories/price_alert_repository.dart';
import 'package:rendezvous_community/src/features/trade_share/presentation/cubit/trade_list_cubit.dart';

class PriceAlertsCubit extends TradeListCubit<PriceAlert> {
  PriceAlertsCubit(
    this._repository, {
    this.filter = PriceAlertListFilter.active,
    this.stockCode,
    this.pageSize = 50,
    this.onChanged,
  });

  final PriceAlertRepository _repository;
  final PriceAlertListFilter filter;
  final String? stockCode;
  final int pageSize;
  final void Function()? onChanged;

  @override
  Future<Paged<PriceAlert>> fetch(String? cursor) =>
      _repository.alerts(filter: filter, stockCode: stockCode, cursor: cursor, limit: pageSize);

  @override
  String keyOf(PriceAlert item) => item.id;

  bool belongs(PriceAlert alert) => switch (filter) {
    PriceAlertListFilter.active => alert.isActive,
    PriceAlertListFilter.history => !alert.isActive,
    PriceAlertListFilter.all => true,
  };

  void saved(PriceAlert alert) {
    replace(alert.id, belongs(alert) ? alert : null);
    onChanged?.call();
  }

  Future<bool> delete(PriceAlert alert) => runFor(alert.id, () async {
    await _repository.delete(alert.id);
    replace(alert.id, null);
    onChanged?.call();
  });

  Future<PriceAlert?> reactivate(PriceAlert alert, {List<int>? expiryOptions}) async {
    PriceAlert? result;
    await runFor(alert.id, () async {
      final draft = PriceAlertDraft.fromAlert(alert);
      final keep = expiryOptions == null || expiryOptions.contains(draft.expiryDays);
      final updated = await _repository.update(alert.id, keep ? draft : draft.copyWith(expiryDays: null));
      result = updated;
      saved(updated);
    });
    return result;
  }
}
