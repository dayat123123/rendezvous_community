import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rendezvous_community/src/app/community_host.dart';

part 'notification_preferences.freezed.dart';

const notificationTradeType = 'olt.trade';
const notificationFundsType = 'olt.funds';
const notificationMarketType = 'olt.market';
const notificationHostInfoType = 'olt.info';
const notificationPromoType = 'olt.promo';

bool isHostNotificationType(String type, {CommunityHost? host}) => (host ?? CommunityHost.current).ownsType(type);

const notificationTradeActivityType = 'trade_activity';
const notificationTradeShareType = 'trade_share';

bool isTradeShareNotificationType(String type) =>
    type == notificationTradeActivityType || type == notificationTradeShareType;

final _digestTimePattern = RegExp(r'^([01][0-9]|2[0-3]):[0-5][0-9]$');

bool isValidDigestTime(Object? value) => value is String && _digestTimePattern.hasMatch(value);

@freezed
abstract class NotificationTypePreference with _$NotificationTypePreference {
  const factory NotificationTypePreference({
    required String type,
    bool? inApp,
    @Default(true) bool push,
    @Default(false) bool inAppLocked,
  }) = _NotificationTypePreference;

  const NotificationTypePreference._();

  bool get supportsInApp => inApp != null;
  bool get isHost => isHostNotificationType(type);
  bool isFromHost(CommunityHost host) => host.ownsType(type);
}

@freezed
abstract class QuietHours with _$QuietHours {
  const factory QuietHours({
    @Default(false) bool enabled,
    String? start,
    String? end,
    @Default('Asia/Jakarta') String timezone,
  }) = _QuietHours;
}

@freezed
abstract class NotificationPreferences with _$NotificationPreferences {
  const factory NotificationPreferences({
    @Default(<NotificationTypePreference>[]) List<NotificationTypePreference> types,
    @Default(QuietHours()) QuietHours quietHours,
    @Default(60) int aggregateMinutes,
    String? watchlistDigestTime,
  }) = _NotificationPreferences;

  const NotificationPreferences._();

  NotificationTypePreference? of(String type) => types.where((t) => t.type == type).firstOrNull;
}

class NotificationPreferenceChange {
  const NotificationPreferenceChange({required this.type, this.inApp, this.push});

  final String type;
  final bool? inApp;
  final bool? push;
}
