import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/features/config/data/repositories/client_config_repository_impl.dart';
import 'package:rendezvous_community/src/features/feed/data/models/post_info_card_model.dart';
import 'package:rendezvous_community/src/features/feed/data/repositories/feed_repository_impl.dart';
import 'package:rendezvous_community/src/features/legal/data/repositories/legal_repository_impl.dart';
import 'package:rendezvous_community/src/features/notices/data/repositories/notice_repository_impl.dart';

import '../../support/mock_api.dart';

Map<String, Object?> _doc(String title) => {
  'version': InfoCardDocument.supportedVersion,
  'title': title,
  'blocks': <Object?>[],
};

void main() {
  test('the community language collapses to the two server languages', () {
    expect(CommunityLanguage.normalize('en'), 'en');
    expect(CommunityLanguage.normalize('en-US'), 'en');
    expect(CommunityLanguage.normalize('en_GB'), 'en');
    expect(CommunityLanguage.normalize('id'), 'id');
    expect(CommunityLanguage.normalize('ms'), 'id');
    expect(CommunityLanguage.normalize(null), isNull);
    expect(CommunityLanguage.normalize(''), isNull);
    final language = CommunityLanguage()..set('en_US');
    expect(language.value, 'en');
  });

  group('server text language', () {
    test('client config asks for the app language when one is set', () async {
      final api = mockApi();
      when(() => api.currentUserId).thenReturn('u-1');
      when(() => api.rpcValue('get_client_config', any())).thenAnswer((_) async => <String, Object?>{});
      await ClientConfigRepositoryImpl(api, language: () => 'en').fetch(platform: 'windows');
      verify(
        () => api.rpcValue('get_client_config', {'p_platform': 'windows', 'p_app_version': null, 'p_language': 'en'}),
      ).called(1);
    });

    test('nothing new is sent while no language is set', () async {
      final api = mockApi();
      when(() => api.currentUserId).thenReturn('u-1');
      when(() => api.rpcValue('get_client_config', any())).thenAnswer((_) async => <String, Object?>{});
      await ClientConfigRepositoryImpl(api, language: () => null).fetch();
      verify(() => api.rpcValue('get_client_config', {'p_platform': null, 'p_app_version': null})).called(1);
    });

    test('notices, legal documents and pinned posts ask for the app language', () async {
      final api = mockApi();
      when(() => api.rpcValue('get_app_notice', any())).thenAnswer((_) async => {'title': 'Notice'});
      when(() => api.rpcRows('get_legal_documents', any())).thenAnswer((_) async => []);
      when(() => api.rpcRows('get_pinned_posts', any())).thenAnswer((_) async => []);

      await NoticeRepositoryImpl(api, language: () => 'en').get('n-1');
      await LegalRepositoryImpl(api, language: () => 'en').getDocuments();
      await FeedRepositoryImpl(api, null, null, null, () => 'en').getPinned(const StockFeedScope('BBCA'));

      verify(() => api.rpcValue('get_app_notice', {'p_id': 'n-1', 'p_language': 'en'})).called(1);
      verify(() => api.rpcRows('get_legal_documents', {'p_language': 'en'})).called(1);
      verify(
        () => api.rpcRows('get_pinned_posts', {'p_scope': 'stock', 'p_stock_code': 'BBCA', 'p_language': 'en'}),
      ).called(1);
    });
  });

  test('announcements prefer the English fields for English readers', () {
    final n = AppNotification(
      id: 'n-1',
      type: NotificationType.announcement,
      payload: const {'title': 'Judul', 'body': 'Isi', 'title_en': 'Title', 'body_en': 'Body'},
      createdAt: DateTime.utc(2026, 12, 2),
      cursor: 'c',
    );
    expect(n.localizedTitle('en'), 'Title');
    expect(n.localizedBody('en'), 'Body');
    expect(n.localizedTitle('id'), 'Judul');
    expect(n.localizedBody('id'), 'Isi');
  });

  test('research cards show the English document for English readers when present', () {
    final card = infoCardFromAttachments([
      {'type': 'card', 'source': 'research', 'document': _doc('Ringkasan'), 'document_en': _doc('Summary')},
    ])!;
    expect(card.documentFor('en').title, 'Summary');
    expect(card.documentFor('id').title, 'Ringkasan');
    final old = infoCardFromAttachments([
      {'type': 'card', 'source': 'research', 'document': _doc('Ringkasan')},
    ])!;
    expect(old.documentFor('en').title, 'Ringkasan');
  });
}
