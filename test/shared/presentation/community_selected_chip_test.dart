import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/rendezvous_community.dart';

void main() {
  testWidgets('a picked item is a pill in the selection colors with a remove', (tester) async {
    var removed = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: CommunitySelectedChip(
              key: const ValueKey('chip'),
              label: r'$BBCA',
              leading: const CircleAvatar(radius: CommunitySelectedChip.avatarRadius),
              onRemove: () => removed++,
            ),
          ),
        ),
      ),
    );
    final context = tester.element(find.byKey(const ValueKey('chip')));
    final style = CommunityStyle.of(context);
    final box = tester.widget<Container>(
      find.descendant(of: find.byKey(const ValueKey('chip')), matching: find.byType(Container)).first,
    );
    final decoration = box.decoration! as BoxDecoration;
    expect(decoration.color, style.selectionFill);
    expect(decoration.borderRadius, BorderRadius.circular(16));
    expect((decoration.border! as Border).top, style.selectionSide);
    expect(tester.widget<Text>(find.text(r'$BBCA')).style?.color, style.selectionLabel(const TextStyle()).color);
    expect(tester.getSize(find.byKey(const ValueKey('chip'))).height, CommunitySelectedChip.height);

    await tester.tap(find.byIcon(Icons.close_rounded));
    expect(removed, 1);
  });

  test('picked stocks, members and the alert stock filter use the shared chip', () {
    for (final path in [
      'lib/src/features/chat/presentation/widgets/stock_cards.dart',
      'lib/src/features/chat/presentation/widgets/new_group_dialog.dart',
      'lib/src/features/price_alerts/presentation/widgets/community_price_alerts_page.dart',
    ]) {
      final source = File(path).readAsStringSync();
      expect(source, isNot(contains('InputChip(')), reason: path);
      expect(source, contains('CommunitySelectedChip('), reason: path);
    }
  });
}
