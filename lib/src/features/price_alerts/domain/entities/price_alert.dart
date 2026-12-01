import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rendezvous_community/src/features/idea/domain/entities/post_idea.dart';

part 'price_alert.freezed.dart';

const priceAlertNoteMaxLength = 120;

const priceAlertMinPercent = 0.5;

const priceAlertMaxPercent = 100.0;

const priceAlertMaxPrice = 100000000;

enum PriceAlertKind {
  priceAbove('price_above'),
  priceBelow('price_below'),
  dayChange('day_change'),
  refChange('ref_change');

  const PriceAlertKind(this.wire);
  final String wire;

  bool get usesTarget => this == priceAbove || this == priceBelow;

  bool get usesPercent => this == dayChange || this == refChange;

  static PriceAlertKind? parse(String? wire) => values.where((k) => k.wire == wire).firstOrNull;
}

enum PriceAlertDirection {
  up,
  down,
  both;

  static PriceAlertDirection? parse(String? wire) => values.where((d) => d.name == wire).firstOrNull;
}

enum PriceAlertStatus {
  active('active'),
  triggered('triggered'),
  expired('expired'),
  voided('void');

  const PriceAlertStatus(this.wire);
  final String wire;

  static PriceAlertStatus? parse(String? wire) => values.where((s) => s.wire == wire).firstOrNull;
}

enum PriceAlertListFilter { active, history, all }

enum PriceAlertQuoteSource {
  intraday,
  daily;

  static PriceAlertQuoteSource parse(String? wire) => wire == 'daily' ? daily : intraday;
}

bool isPriceAlertPrice(int? price) => price != null && price < priceAlertMaxPrice && isIdxPrice(price);

bool isPriceAlertPercent(double? percent) {
  if (percent == null || percent < priceAlertMinPercent || percent > priceAlertMaxPercent) return false;
  final tenths = percent * 10;
  return (tenths - tenths.round()).abs() < 1e-6;
}

@freezed
abstract class PriceAlertQuote with _$PriceAlertQuote {
  const factory PriceAlertQuote({
    required String code,
    double? last,
    double? high,
    double? low,
    double? prevClose,
    double? changePct,
    DateTime? tradeDate,
    DateTime? asOf,
    @Default(PriceAlertQuoteSource.intraday) PriceAlertQuoteSource source,
    @Default(false) bool suspended,
  }) = _PriceAlertQuote;

  const PriceAlertQuote._();

  bool get isDaily => source == PriceAlertQuoteSource.daily;
}

@freezed
abstract class PriceAlert with _$PriceAlert {
  const factory PriceAlert({
    required String id,
    required String stockCode,
    required PriceAlertKind kind,
    required PriceAlertStatus status,
    required int expiryDays,
    int? targetPrice,
    double? percent,
    PriceAlertDirection? direction,
    int? refPrice,
    String? note,
    String? voidReason,
    DateTime? createdAt,
    DateTime? armedAt,
    DateTime? expiresAt,
    DateTime? triggeredAt,
    DateTime? triggeredAsOf,
    PriceAlertDirection? triggeredDirection,
    double? triggeredPrice,
    double? triggeredBase,
    double? triggeredChange,
    PriceAlertQuote? quote,
    double? refChange,
  }) = _PriceAlert;

  const PriceAlert._();

  bool get isActive => status == PriceAlertStatus.active;
}

enum PriceAlertDraftProblem { stock, targetPrice, percent, refPrice, note }

@freezed
abstract class PriceAlertDraft with _$PriceAlertDraft {
  const factory PriceAlertDraft({
    required String stockCode,
    @Default(PriceAlertKind.priceAbove) PriceAlertKind kind,
    int? targetPrice,
    double? percent,
    @Default(PriceAlertDirection.both) PriceAlertDirection direction,
    int? refPrice,
    int? expiryDays,
    @Default('') String note,
  }) = _PriceAlertDraft;

  const PriceAlertDraft._();

  factory PriceAlertDraft.fromAlert(PriceAlert alert) => PriceAlertDraft(
    stockCode: alert.stockCode,
    kind: alert.kind,
    targetPrice: alert.targetPrice,
    percent: alert.percent,
    direction: alert.direction ?? PriceAlertDirection.both,
    refPrice: alert.refPrice,
    expiryDays: alert.expiryDays,
    note: alert.note ?? '',
  );

  String get code => stockCode.trim().toUpperCase();

  String get trimmedNote => note.trim();

  PriceAlertDraftProblem? get problem {
    if (!ideaStockPattern.hasMatch(code)) return PriceAlertDraftProblem.stock;
    if (kind.usesTarget && !isPriceAlertPrice(targetPrice)) return PriceAlertDraftProblem.targetPrice;
    if (kind.usesPercent && !isPriceAlertPercent(percent)) return PriceAlertDraftProblem.percent;
    if (kind == PriceAlertKind.refChange && refPrice != null && !isPriceAlertPrice(refPrice)) {
      return PriceAlertDraftProblem.refPrice;
    }
    if (trimmedNote.length > priceAlertNoteMaxLength) return PriceAlertDraftProblem.note;
    return null;
  }

  bool get isValid => problem == null;

  Map<String, Object?> toJson() {
    final percent = this.percent;
    return {
      'stock_code': code,
      'kind': kind.wire,
      if (kind.usesTarget) 'target_price': targetPrice,
      if (kind.usesPercent) ...{
        'percent': percent == null ? null : (percent * 10).round() / 10,
        'direction': direction.name,
      },
      if (kind == PriceAlertKind.refChange && refPrice != null) 'ref_price': refPrice,
      if (expiryDays != null) 'expiry_days': expiryDays,
      if (trimmedNote.isNotEmpty) 'note': trimmedNote,
    };
  }
}

@freezed
abstract class PriceAlertConfig with _$PriceAlertConfig {
  const factory PriceAlertConfig({
    @Default(false) bool enabled,
    @Default(0) int maxActive,
    @Default(0) int maxPerStock,
    @Default(0) int maxStocks,
    @Default(<int>[]) List<int> expiryDays,
    int? defaultExpiry,
    @Default(<String>[]) List<String> excluded,
    @Default(0) int activeCount,
    @Default(0) int stockCount,
    @Default(false) bool canCreate,
  }) = _PriceAlertConfig;

  const PriceAlertConfig._();

  bool get available => enabled && canCreate && expiryDays.isNotEmpty;

  bool get atLimit => maxActive > 0 && activeCount >= maxActive;

  bool excludes(String code) => excluded.contains(code.trim().toUpperCase());

  int? get initialExpiry => expiryDays.contains(defaultExpiry) ? defaultExpiry : expiryDays.firstOrNull;
}
