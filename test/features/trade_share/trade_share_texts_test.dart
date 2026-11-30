import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/gen/community_localizations.dart';

void main() {
  test('one minute reads as singular in English and stays correct in Indonesian', () {
    final en = lookupCommunityLocalizations(const Locale('en'));
    expect(en.tradeShareDelayHint(1), 'Notifications are sent at least 1 minute after the trade.');
    expect(en.tradeShareDelayHint(15), 'Notifications are sent at least 15 minutes after the trade.');
    expect(en.tradeShareHintActive(1), 'Your trades are shared with subscribers 1 minute after they match.');
    expect(en.tradeShareHintActive(30), 'Your trades are shared with subscribers 30 minutes after they match.');

    final id = lookupCommunityLocalizations(const Locale('id'));
    expect(id.tradeShareDelayHint(1), 'Notifikasi dikirim paling cepat 1 menit setelah trade.');
    expect(id.tradeShareHintActive(1), 'Trade Anda dibagikan ke pelanggan 1 menit setelah match.');
  });
}
