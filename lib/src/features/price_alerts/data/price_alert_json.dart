import 'package:rendezvous_community/src/features/price_alerts/domain/entities/price_alert.dart';

double? _number(Object? value) => switch (value) {
  final num n => n.toDouble(),
  final String s => double.tryParse(s),
  _ => null,
};

int? _whole(Object? value) => _number(value)?.round();

DateTime? _date(Object? value) => value is String ? DateTime.tryParse(value) : null;

String? _text(Object? value) => value is String && value.isNotEmpty ? value : null;

PriceAlertQuote? parsePriceAlertQuote(Object? json) {
  if (json is! Map) return null;
  final code = _text(json['code']);
  if (code == null) return null;
  return PriceAlertQuote(
    code: code,
    last: _number(json['last']),
    high: _number(json['high']),
    low: _number(json['low']),
    prevClose: _number(json['prev_close']),
    changePct: _number(json['change_pct']),
    tradeDate: _date(json['trade_date']),
    asOf: _date(json['as_of']),
    source: PriceAlertQuoteSource.parse(json['source'] as String?),
    suspended: json['suspended'] == true,
  );
}

PriceAlert? parsePriceAlert(Object? json) {
  if (json is! Map) return null;
  final id = _text(json['id']);
  final code = _text(json['stock_code']);
  final kind = PriceAlertKind.parse(json['kind'] as String?);
  final status = PriceAlertStatus.parse(json['status'] as String?);
  if (id == null || code == null || kind == null || status == null) return null;
  return PriceAlert(
    id: id,
    stockCode: code,
    kind: kind,
    status: status,
    expiryDays: _whole(json['expiry_days']) ?? 0,
    targetPrice: _whole(json['target_price']),
    percent: _number(json['percent']),
    direction: PriceAlertDirection.parse(json['direction'] as String?),
    refPrice: _whole(json['ref_price']),
    note: _text(json['note']),
    voidReason: _text(json['void_reason']),
    createdAt: _date(json['created_at']),
    armedAt: _date(json['armed_at']),
    expiresAt: _date(json['expires_at']),
    triggeredAt: _date(json['triggered_at']),
    triggeredAsOf: _date(json['triggered_as_of']),
    triggeredDirection: PriceAlertDirection.parse(json['triggered_direction'] as String?),
    triggeredPrice: _number(json['triggered_price']),
    triggeredBase: _number(json['triggered_base']),
    triggeredChange: _number(json['triggered_change']),
    quote: parsePriceAlertQuote(json['quote']),
    refChange: _number(json['ref_change']),
  );
}

PriceAlertConfig parsePriceAlertConfig(Object? json) {
  if (json is! Map) return const PriceAlertConfig();
  final expiry = json['expiry_days'];
  final excluded = json['excluded'];
  return PriceAlertConfig(
    enabled: json['enabled'] == true,
    maxActive: _whole(json['max_active']) ?? 0,
    maxPerStock: _whole(json['max_per_stock']) ?? 0,
    maxStocks: _whole(json['max_stocks']) ?? 0,
    expiryDays: [
      if (expiry is List)
        for (final days in expiry)
          if (_whole(days) case final int value when value > 0) value,
    ],
    defaultExpiry: _whole(json['default_expiry']),
    excluded: [
      if (excluded is List)
        for (final code in excluded)
          if (_text(code) case final String value) value.toUpperCase(),
    ],
    activeCount: _whole(json['active_count']) ?? 0,
    stockCount: _whole(json['stock_count']) ?? 0,
    canCreate: json['can_create'] == true,
  );
}
