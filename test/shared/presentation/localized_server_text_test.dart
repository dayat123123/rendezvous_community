import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/features/chat/presentation/widgets/attachment_picker.dart';
import 'package:rendezvous_community/src/features/media/presentation/widgets/document_attachments.dart';
import 'package:rendezvous_community/src/features/notifications/presentation/widgets/community_notifications.dart';
import 'package:rendezvous_community/src/features/trending/presentation/widgets/community_trending.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/l10n.dart'
    show CommunityErrorText, errorDetails, lookupCommunityLocalizations;

final en = lookupCommunityLocalizations(const Locale('en'));
final id = lookupCommunityLocalizations(const Locale('id'));

CommunityException _alertMet(String details) =>
    CommunityException(CommunityErrorKind.invalidInput, code: 'alert_already_met', message: details);

AppNotification _notification(NotificationType type, Map<String, Object?> payload) =>
    AppNotification(id: 'n-1', type: type, payload: payload, createdAt: DateTime.utc(2026, 12, 2), cursor: 'c-1');

void main() {
  group('alert_already_met', () {
    test('a legacy sentence from the server never reaches the user', () {
      final error = _alertMet('Harga \$BBCA sekarang 8.700, kondisi alert sudah terpenuhi');
      expect(en.errorMessage(error), en.errorAlertAlreadyMet);
      expect(id.errorMessage(error), id.errorAlertAlreadyMet);
    });

    test('structured details are formatted in the reader language', () {
      final error = _alertMet('{"stock_code":"BBCA","price":8700}');
      expect(en.errorMessage(error), '\$BBCA is at 8,700 now, so this alert is already met.');
      expect(id.errorMessage(error), 'Harga \$BBCA sekarang 8.700, kondisi alert sudah terpenuhi.');
    });

    test('a day move is shown as a signed percent', () {
      final error = _alertMet('{"stock_code":"TLKM","change_pct":5.25}');
      expect(en.errorMessage(error), '\$TLKM has already moved +5.25% today, so this alert is already met.');
      expect(id.errorMessage(error), contains('+5,25%'));
    });

    test('details that are not a JSON object are ignored', () {
      expect(errorDetails(null), isNull);
      expect(errorDetails('teks biasa'), isNull);
      expect(errorDetails('{broken'), isNull);
      expect(errorDetails('{"price":1}'), {'price': 1});
    });
  });

  test('trade share and comment codes have their own message', () {
    String text(String code) =>
        en.errorMessage(CommunityException(CommunityErrorKind.invalidInput, code: code, message: 'Indonesian text'));
    expect(text('risk_outdated'), en.errorRiskOutdated);
    expect(text('terms_outdated'), en.errorTermsOutdated);
    expect(text('cannot_subscribe'), en.errorCannotSubscribe);
    expect(text('subscription_not_found'), en.errorSubscriptionNotFound);
    expect(text('not_eligible'), en.errorNotEligible);
    expect(text('already_applied'), en.errorAlreadyApplied);
    expect(text('confirmation_required'), en.errorConfirmationRequired);
    expect(text('comment_not_found'), en.errorCommentNotFound);
  });

  group('idea notifications', () {
    test('a finished idea is built from its codes, not the server sentence', () {
      final n = _notification(NotificationType.idea, {
        'stock_code': 'BBCA',
        'status': 'target_hit',
        'change_pct': 12.5,
        'title': 'Ide \$BBCA Anda tercapai',
        'body': 'Target 9.000 tercapai pada 2 Des, +12,5% dari harga acuan.',
      });
      expect(notificationIdeaTitle(en, n), '\$BBCA idea: Target reached');
      expect(notificationIdeaBody(en, n), 'Price +12.5% from the reference price.');
      expect(notificationIdeaBody(id, n), 'Harga +12,5% dari harga acuan.');
    });

    test('an expired idea mentions the trading days when the server sends them', () {
      final n = _notification(NotificationType.idea, {
        'stock_code': 'BBCA',
        'status': 'expired',
        'change_pct': -3,
        'days_used': 20,
      });
      expect(notificationIdeaBody(en, n), 'After 20 trading days, price -3% from the reference price.');
    });

    test('a void idea explains the reason in the reader language', () {
      final n = _notification(NotificationType.idea, {
        'stock_code': 'BBCA',
        'status': 'void',
        'void_reason': 'moderator',
        'body': 'Dibatalkan moderator.',
      });
      expect(notificationIdeaTitle(en, n), '\$BBCA idea: Not scored');
      expect(notificationIdeaBody(en, n), 'Cancelled by a moderator.');
    });

    test('an idea without codes falls back to the server text', () {
      final n = _notification(NotificationType.idea, {'title': 'Judul', 'body': 'Isi'});
      expect(notificationIdeaTitle(en, n), 'Judul');
      expect(notificationIdeaBody(en, n), 'Isi');
    });
  });

  test('appeal decisions are explained in the reader language', () {
    AppNotification appeal(String status, String target) =>
        _notification(NotificationType.appeal, {'status': status, 'target_type': target, 'body': 'Teks server'});
    expect(notificationAppealBody(en, appeal('accepted', 'sanction')), en.notifAppealSanctionLifted);
    expect(notificationAppealBody(en, appeal('accepted', 'post')), en.notifAppealContentRestored);
    expect(notificationAppealBody(en, appeal('rejected', 'post')), en.notifAppealUpheld);
  });

  test('trade share fallbacks pick the reader language from a localized payload', () {
    final n = _notification(NotificationType.tradeShare, {
      'action': 'something_new',
      'title': {'id': 'Judul', 'en': 'Title'},
      'body': {'id': 'Isi', 'en': 'Body'},
    });
    expect(notificationTradeShareTitle(en, n, 'Ana'), 'Title');
    expect(notificationTradeShareBody(en, n), 'Body');
    expect(notificationTradeShareTitle(id, n, 'Ana'), 'Judul');
  });

  test('unknown codes get a readable label instead of the raw code', () {
    expect(en.tradeCheckLabel('brand_new_check'), en.tradeShareCheckOther);
    expect(notificationTypeLabel(en, 'olt.custom'), 'olt.custom');
  });

  test('numbers follow the reader language', () {
    expect(documentSize(3 * 1024 * 1024 + 300 * 1024, locale: 'id'), '3,3 MB');
    expect(documentSize(3 * 1024 * 1024 + 300 * 1024, locale: 'en'), '3.3 MB');
    expect(documentSize(3 * 1024 * 1024 + 300 * 1024), '3.3 MB');
    expect(attachmentLimitLabel(25 * 1024 * 1024, locale: 'id'), '25 MB');
    expect(formatGrowth(12.5, locale: 'id'), '12,5');
    expect(formatGrowth(12.5), '12.5');
    expect(formatGrowth(1200, locale: 'en'), '1,200');
  });
}
