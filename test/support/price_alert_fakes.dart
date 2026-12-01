import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/features/price_alerts/data/price_alert_json.dart';

import 'fakes.dart';
import 'feature_fakes.dart';

const alertConfig = PriceAlertConfig(
  enabled: true,
  canCreate: true,
  maxActive: 20,
  maxPerStock: 5,
  maxStocks: 10,
  expiryDays: [7, 30, 90],
  defaultExpiry: 30,
  activeCount: 3,
  stockCount: 2,
);

Map<String, dynamic> quoteJson({
  String code = 'BBCA',
  double? last = 10500.00,
  String source = 'intraday',
  double? changePct = 1.2,
}) => {
  'code': code,
  'last': last,
  'high': 10600.00,
  'low': 10400.00,
  'prev_close': 10375.00,
  'change_pct': changePct,
  'trade_date': '2026-11-30',
  'as_of': source == 'daily' ? null : '2026-11-30T03:15:00Z',
  'source': source,
  'suspended': false,
};

Map<String, dynamic> alertJson({
  String id = 'a-1',
  String code = 'BBCA',
  String kind = 'price_above',
  String status = 'active',
  double? targetPrice = 10750.00,
  double? percent,
  String? direction,
  double? refPrice,
  String? note,
  String? voidReason,
  Map<String, dynamic>? quote,
  bool withQuote = true,
  double? refChange,
  double? triggeredPrice,
  double? triggeredChange,
  String? triggeredDirection,
  int expiryDays = 30,
}) => {
  'id': id,
  'stock_code': code,
  'kind': kind,
  'target_price': targetPrice,
  'percent': percent,
  'direction': direction,
  'ref_price': refPrice,
  'note': note,
  'expiry_days': expiryDays,
  'status': status,
  'void_reason': voidReason,
  'created_at': '2026-11-28T02:00:00+00:00',
  'armed_at': '2026-11-28T02:00:00+00:00',
  'expires_at': '2026-12-28T02:00:00+00:00',
  'triggered_at': triggeredPrice == null ? null : '2026-11-30T03:15:05+00:00',
  'triggered_as_of': triggeredPrice == null ? null : '2026-11-30T03:15:00+00:00',
  'triggered_direction': triggeredDirection,
  'triggered_price': triggeredPrice,
  'triggered_base': triggeredPrice == null ? null : 10000.00,
  'triggered_change': triggeredChange,
  'quote': withQuote ? (quote ?? quoteJson(code: code)) : null,
  'ref_change': refChange,
};

PriceAlert alertFrom(Map<String, dynamic> json) => parsePriceAlert(json)!;

class FakePriceAlertRepository implements PriceAlertRepository {
  FakePriceAlertRepository({
    this.configValue = alertConfig,
    PriceAlertQuote? quoteValue,
    List<PriceAlert> alerts = const [],
    this.pageSize,
  }) : quoteValue = quoteValue ?? parsePriceAlertQuote(quoteJson()),
       items = [...alerts];

  PriceAlertConfig configValue;
  PriceAlertQuote? quoteValue;
  final List<PriceAlert> items;
  final int? pageSize;
  final created = <PriceAlertDraft>[];
  final updated = <(String, PriceAlertDraft)>[];
  final deleted = <String>[];
  final requests = <(PriceAlertListFilter, String?, String?)>[];
  Object? saveError;
  Object? configError;
  int configCalls = 0;

  PriceAlert _fromDraft(String id, PriceAlertDraft draft) => PriceAlert(
    id: id,
    stockCode: draft.code,
    kind: draft.kind,
    status: PriceAlertStatus.active,
    expiryDays: draft.expiryDays ?? configValue.initialExpiry ?? 30,
    targetPrice: draft.kind.usesTarget ? draft.targetPrice : null,
    percent: draft.kind.usesPercent ? draft.percent : null,
    direction: draft.kind.usesPercent ? draft.direction : null,
    refPrice: draft.kind == PriceAlertKind.refChange ? draft.refPrice : null,
    note: draft.trimmedNote.isEmpty ? null : draft.trimmedNote,
    expiresAt: DateTime.utc(2026, 12, 30),
    quote: quoteValue,
  );

  @override
  Future<PriceAlertConfig> config() async {
    configCalls++;
    final error = configError;
    if (error != null) throw error;
    return configValue;
  }

  @override
  Future<PriceAlertQuote?> quote(String stockCode) async => quoteValue;

  @override
  Future<PriceAlert> create(PriceAlertDraft draft) async {
    final error = saveError;
    if (error != null) throw error;
    created.add(draft);
    final alert = _fromDraft('a-new-${created.length}', draft);
    items.insert(0, alert);
    return alert;
  }

  @override
  Future<PriceAlert> update(String id, PriceAlertDraft draft) async {
    final error = saveError;
    if (error != null) throw error;
    updated.add((id, draft));
    final alert = _fromDraft(id, draft);
    final index = items.indexWhere((a) => a.id == id);
    if (index >= 0) items[index] = alert;
    return alert;
  }

  @override
  Future<void> delete(String id) async {
    deleted.add(id);
    items.removeWhere((a) => a.id == id);
  }

  @override
  Future<Paged<PriceAlert>> alerts({
    PriceAlertListFilter filter = PriceAlertListFilter.active,
    String? stockCode,
    String? cursor,
    int limit = 50,
  }) async {
    requests.add((filter, stockCode, cursor));
    final matching = [
      for (final alert in items)
        if ((filter == PriceAlertListFilter.all || (filter == PriceAlertListFilter.active) == alert.isActive) &&
            (stockCode == null || alert.stockCode == stockCode))
          alert,
    ];
    final size = pageSize ?? limit;
    final start = cursor == null ? 0 : int.parse(cursor);
    final end = (start + size).clamp(0, matching.length);
    return Paged(matching.sublist(start, end), nextCursor: end < matching.length ? '$end' : null);
  }
}

class FakePriceAlertFeatures extends FakeFeatureDependencies implements CommunityPriceAlertDependencies {
  FakePriceAlertFeatures(FakePriceAlertRepository repository) : priceAlerts = CommunityPriceAlerts(repository);

  @override
  final CommunityPriceAlerts priceAlerts;

  @override
  void dispose() {
    priceAlerts.dispose();
    super.dispose();
  }
}

Future<void> pumpPriceAlertApp(
  WidgetTester tester,
  Widget child, {
  FakePriceAlertFeatures? features,
  CommunityDependencies? dependencies,
  Locale locale = const Locale('id'),
  Size size = const Size(900, 1400),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final body = features == null ? child : CommunityFeatureScope(dependencies: features, child: child);
  await tester.pumpWidget(
    MaterialApp(
      locale: locale,
      localizationsDelegates: communityLocalizationsDelegates,
      supportedLocales: CommunityLocalizations.supportedLocales,
      home: Scaffold(
        body: CommunityScope(dependencies: dependencies ?? FakeDependencies(), child: body),
      ),
    ),
  );
}
