import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/features/chat/data/models/chat_models.dart';
import 'package:rendezvous_community/src/features/chat/presentation/widgets/room_tile.dart';
import 'package:rendezvous_community/src/features/message_requests/data/models/message_request_model.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/l10n.dart' show lookupCommunityLocalizations;

import '../../support/mock_api.dart';

final en = lookupCommunityLocalizations(const Locale('en'));
final id = lookupCommunityLocalizations(const Locale('id'));

String _error(CommunityLocalizations l10n, String code, String details) =>
    l10n.errorMessage(CommunityException(CommunityErrorKind.invalidInput, code: code, message: details));

void main() {
  group('room previews', () {
    test('attachments and deleted messages use the reader language', () {
      expect(roomPreviewText(en, preview: '[lampiran]', kind: 'attachment'), en.attachment);
      expect(roomPreviewText(en, preview: '[pesan dihapus]', kind: 'deleted'), en.messageDeleted);
      expect(roomPreviewText(id, preview: '[pesan dihapus]', kind: 'deleted'), id.messageDeleted);
    });

    test('a text message is shown as typed, even when it looks like a placeholder', () {
      expect(roomPreviewText(en, preview: '[lampiran]', kind: 'text'), '[lampiran]');
      expect(roomPreviewText(en, preview: 'Halo', kind: null), 'Halo');
      expect(roomPreviewText(en, preview: null, kind: null), isNull);
    });

    test('group events are built from their payload', () {
      final text = roomPreviewText(
        en,
        preview: 'Ana mengganti nama grup menjadi Swing',
        kind: 'group_event',
        payload: const {'event': 'renamed', 'actor_id': 'u2', 'actor_name': 'Ana', 'name': 'Swing'},
      );
      expect(text, en.groupEventRenamed('Ana', 'Swing'));
    });

    test('support system messages pick the reader language and fall back to the preview', () {
      const payload = {
        'code': 'ticket_opened',
        'texts': {'id': 'Tiket dibuka', 'en': 'Ticket opened'},
      };
      expect(roomPreviewText(en, preview: 'Tiket dibuka', kind: 'system', payload: payload), 'Ticket opened');
      expect(roomPreviewText(id, preview: 'Tiket dibuka', kind: 'csat', payload: payload), 'Tiket dibuka');
      expect(roomPreviewText(en, preview: 'Tiket dibuka', kind: 'system'), 'Tiket dibuka');
    });

    test('room rows and preview polls carry the kind and payload', () {
      final room = RoomSummaryModel.fromJson({
        ...roomRow(),
        'last_message_kind': 'group_event',
        'last_message_payload': {'event': 'left', 'actor_id': 'u2', 'actor_name': 'Ana'},
      }).toEntity();
      expect(room.lastMessageKind, 'group_event');
      expect(room.lastMessagePayload?['event'], 'left');

      final page = parseRoomPreviewPage({
        'rooms': [
          {'room_id': 'r-1', 'last_message_preview': '[lampiran]', 'last_message_kind': 'attachment'},
        ],
      });
      expect(page.previews.single.lastMessageKind, 'attachment');
    });

    test('message requests carry the kind of the last message', () {
      final request = MessageRequestModel.fromJson({
        'room_id': 'r-1',
        'sender_id': 'u-2',
        'last_message_preview': '[lampiran]',
        'last_message_kind': 'attachment',
        'created_at': '2026-12-02T03:00:00Z',
      }).toEntity();
      expect(request.lastMessageKind, 'attachment');
    });
  });

  group('limit errors with numbers', () {
    test('limits show the number from the server', () {
      expect(_error(en, 'price_alert_limit', '{"max":20}'), contains('20'));
      expect(_error(id, 'idea_limit', '{"max":5}'), contains('5'));
      expect(_error(en, 'too_many_links', '{"max":3}'), contains('3'));
      expect(_error(en, 'pin_limit', '{"max":10}'), contains('10'));
      expect(_error(en, 'query_too_short', '{"min":2}'), contains('2'));
      expect(_error(en, 'edit_window_expired', '{"minutes":15}'), contains('15'));
      expect(_error(en, 'edit_window_closed', '{"minutes":15}'), contains('15'));
      expect(_error(en, 'attachment_too_large', '{"max_bytes":26214400}'), contains('25 MB'));
      expect(_error(en, 'attachment_too_long', '{"max_seconds":180}'), contains('180'));
      expect(_error(en, 'subscription_limit', '{"max":30}'), contains('30'));
    });

    test('an idea target on the wrong side names the last price', () {
      final text = _error(en, 'invalid_idea_levels', '{"direction":"bullish","last_price":8700}');
      expect(text, contains('8,700'));
      expect(text, isNot(en.errorInvalidIdeaLevels));
      expect(_error(id, 'invalid_idea_levels', '{"direction":"bearish","last_price":8700}'), contains('8.700'));
    });

    test('old servers keep the generic text', () {
      expect(_error(en, 'price_alert_limit', 'Maksimal 20 alert aktif'), en.errorPriceAlertLimit);
      expect(_error(en, 'invalid_idea_levels', 'Harga batas salah'), en.errorInvalidIdeaLevels);
      expect(_error(en, 'too_many_links', 'Terlalu banyak tautan'), en.errorTooManyLinks);
      expect(_error(en, 'subscription_limit', 'x'), en.errorSubscriptionLimit);
    });
  });
}
