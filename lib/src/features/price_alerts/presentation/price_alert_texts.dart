import 'package:intl/intl.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/entities/price_alert.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/gen/community_localizations.dart';

extension PriceAlertTexts on CommunityLocalizations {
  String alertPrice(num value) => NumberFormat.decimalPattern(localeName).format(value);

  String alertPercent(double value) => '${NumberFormat('#,##0.#', localeName).format(value.abs())}%';

  String alertChange(double value) => '${NumberFormat('+#,##0.##;-#,##0.##', localeName).format(value)}%';

  String alertPercentInput(double value) => NumberFormat('0.#', localeName).format(value);

  double? parseAlertPercent(String text) => double.tryParse(text.trim().replaceAll(',', '.'));

  String alertDate(DateTime time) => DateFormat.yMMMd(localeName).format(time.toLocal());

  String alertDateTime(DateTime time) => DateFormat.yMMMd(localeName).add_Hm().format(time.toLocal());

  String alertKindLabel(PriceAlertKind kind) => switch (kind) {
    PriceAlertKind.priceAbove => priceAlertKindAbove,
    PriceAlertKind.priceBelow => priceAlertKindBelow,
    PriceAlertKind.dayChange => priceAlertKindDayChange,
    PriceAlertKind.refChange => priceAlertKindRefChange,
  };

  String alertDirectionLabel(PriceAlertDirection direction) => switch (direction) {
    PriceAlertDirection.up => priceAlertDirectionUp,
    PriceAlertDirection.down => priceAlertDirectionDown,
    PriceAlertDirection.both => priceAlertDirectionBoth,
  };

  String alertStatusLabel(PriceAlertStatus status) => switch (status) {
    PriceAlertStatus.active => priceAlertStatusActive,
    PriceAlertStatus.triggered => priceAlertStatusTriggered,
    PriceAlertStatus.expired => priceAlertStatusExpired,
    PriceAlertStatus.voided => priceAlertStatusVoid,
  };

  String? alertVoidReason(String? reason) => switch (reason) {
    'corporate_action' => priceAlertVoidCorporateAction,
    _ => null,
  };

  String alertCondition(PriceAlert alert) {
    final target = alert.targetPrice;
    final percent = alertPercent(alert.percent ?? 0);
    final ref = alert.refPrice;
    final refText = ref == null ? '' : alertPrice(ref);
    final direction = alert.direction ?? PriceAlertDirection.both;
    return switch (alert.kind) {
      PriceAlertKind.priceAbove => priceAlertConditionAbove(target == null ? '' : alertPrice(target)),
      PriceAlertKind.priceBelow => priceAlertConditionBelow(target == null ? '' : alertPrice(target)),
      PriceAlertKind.dayChange => switch (direction) {
        PriceAlertDirection.up => priceAlertConditionDayUp(percent),
        PriceAlertDirection.down => priceAlertConditionDayDown(percent),
        PriceAlertDirection.both => priceAlertConditionDayBoth(percent),
      },
      PriceAlertKind.refChange => switch (direction) {
        PriceAlertDirection.up => priceAlertConditionRefUp(percent, refText),
        PriceAlertDirection.down => priceAlertConditionRefDown(percent, refText),
        PriceAlertDirection.both => priceAlertConditionRefBoth(percent, refText),
      },
    };
  }

  String? alertTriggered(PriceAlert alert) {
    final price = alert.triggeredPrice;
    final at = alert.triggeredAsOf ?? alert.triggeredAt;
    if (price == null || at == null) return null;
    final change = alert.triggeredChange;
    final value = change == null || alert.kind.usesTarget
        ? alertPrice(price)
        : '${alertPrice(price)} (${alertChange(change)})';
    return priceAlertTriggeredAt(value, alertDateTime(at));
  }
}
