import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/features/notifications/data/models/notification_model.dart';

import '../../support/fakes.dart';
import '../../support/price_alert_fakes.dart';

AppNotification _notification(String id, Map<String, Object?> payload) => NotificationModel.fromJson({
  'id': id,
  'type': 'price_alert',
  'actor_id': null,
  'actor_username': null,
  'payload': payload,
  'event_count': 1,
  'read_at': null,
  'created_at': DateTime.now().toUtc().subtract(const Duration(minutes: 2)).toIso8601String(),
  'cursor': 'c-$id',
}).toEntity()!;

final _triggered = _notification('n-1', {
  'alert_id': 'a-1',
  'event': 'triggered',
  'stock_code': 'BBCA',
  'kind': 'price_above',
  'direction': 'up',
  'target_price': 10500.00,
  'percent': null,
  'ref_price': null,
  'price': 10525.00,
  'base_price': null,
  'change_pct': null,
  'as_of': '2026-11-30T03:15:00+00:00',
  'void_reason': null,
  'note': null,
  'title': {'id': r'$BBCA menyentuh 10.500', 'en': r'$BBCA reached 10,500'},
  'body': {
    'id': 'Harga mencapai 10.525 pukul 10.15 WIB (target ≥ 10.500).',
    'en': 'Price hit 10,525 at 10:15 WIB (target ≥ 10,500).',
  },
});

final _voided = _notification('n-2', {
  'alert_id': 'a-2',
  'event': 'void',
  'stock_code': 'TLKM',
  'kind': 'ref_change',
  'void_reason': 'corporate_action',
  'title': {'id': r'Alert $TLKM dibatalkan'},
  'body': {'id': 'Harga acuan bursa berubah karena aksi korporasi.'},
});

class _Notifications extends FakeNotificationRepository {
  _Notifications(this.items);

  final List<AppNotification> items;

  @override
  Future<Paged<AppNotification>> getNotifications({String? cursor, int limit = 30}) async => Paged(items);

  @override
  Future<int> unreadCount() async => items.length;

  @override
  Future<void> markRead({List<String>? ids}) async {}
}

Future<List<String>> _pumpList(WidgetTester tester, {Locale locale = const Locale('id')}) async {
  final opened = <String>[];
  final notifications = _Notifications([_triggered, _voided]);
  addTearDown(notifications.dispose);
  await pumpPriceAlertApp(
    tester,
    const CommunityNotificationList(),
    locale: locale,
    dependencies: FakeDependencies(
      notifications: notifications,
      callbacks: CommunityCallbacks(onStockTap: (_, code) => opened.add(code)),
    ),
  );
  await tester.pumpAndSettle();
  return opened;
}

void main() {
  test('price_alert notifications map to their own type', () {
    expect(_triggered.type, NotificationType.priceAlert);
    expect(notificationTypeFromKey('price_alert'), NotificationType.priceAlert);
    expect(notificationTypeKeys[NotificationType.priceAlert], 'price_alert');
    expect(_triggered.priceAlertId, 'a-1');
    expect(_triggered.priceAlertEvent, 'triggered');
    expect(_triggered.stockCode, 'BBCA');
    expect(_triggered.isFromHost(const CommunityHost()), isFalse);
    expect(_voided.priceAlertEvent, 'void');
    expect(_triggered.localizedTitle('en'), r'$BBCA reached 10,500');
    expect(_voided.localizedTitle('en'), r'Alert $TLKM dibatalkan');
  });

  testWidgets('titles and bodies follow the app language and tapping opens the stock', (tester) async {
    final opened = await _pumpList(tester);

    expect(find.text(r'$BBCA menyentuh 10.500'), findsOneWidget);
    expect(find.text('Harga mencapai 10.525 pukul 10.15 WIB (target ≥ 10.500).'), findsOneWidget);
    expect(find.text(r'Alert $TLKM dibatalkan'), findsOneWidget);
    expect(find.byIcon(Icons.notifications_active_outlined), findsNWidgets(2));

    await tester.tap(find.text(r'$BBCA menyentuh 10.500'));
    await tester.pumpAndSettle();

    expect(opened, ['BBCA']);
  });

  testWidgets('English shows the English text and falls back to Indonesian', (tester) async {
    await _pumpList(tester, locale: const Locale('en'));

    expect(find.text(r'$BBCA reached 10,500'), findsOneWidget);
    expect(find.text('Price hit 10,525 at 10:15 WIB (target ≥ 10,500).'), findsOneWidget);
    expect(find.text(r'Alert $TLKM dibatalkan'), findsOneWidget);
  });

  testWidgets('a price alert push opens the stock page', (tester) async {
    final opened = <String>[];
    late BuildContext captured;
    await pumpPriceAlertApp(
      tester,
      Builder(
        builder: (context) {
          captured = context;
          return const SizedBox();
        },
      ),
      dependencies: FakeDependencies(
        notifications: _Notifications(const []),
        callbacks: CommunityCallbacks(onStockTap: (_, code) => opened.add(code)),
      ),
    );

    final handled = openCommunityPush(captured, {
      'source': 'rendezvous_community',
      'type': 'price_alert',
      'notification_id': 'n-1',
      'alert_id': 'a-1',
      'stock_code': 'BBCA',
    });

    expect(handled, isTrue);
    expect(opened, ['BBCA']);
  });
}
