import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/rendezvous_community.dart';

const _fill = Color(0x1F10B981);
const _menuFill = Color(0x0F000000);

CommunityStyle _custom(CommunityStyle style) =>
    style.copyWith(selectedFill: _fill, selectedWeight: FontWeight.w800, menuSelectedFill: _menuFill);

Widget _app(Widget child) => MaterialApp(
  home: Builder(
    builder: (context) {
      final theme = Theme.of(context);
      return Theme(
        data: theme.copyWith(extensions: [_custom(CommunityStyle.fallback(theme))]),
        child: Scaffold(body: Center(child: child)),
      );
    },
  ),
);

void main() {
  test('selection tokens fall back to the accent look and can be replaced', () {
    final base = CommunityStyle.fallback(ThemeData());
    expect(base.selectionFill, base.accentMuted);
    expect(base.selectionSide, BorderSide(color: base.accent, width: base.borderWidth));
    expect(base.menuSelectedFill, isNull);
    final label = base.selectionLabel(const TextStyle(fontSize: 12));
    expect(label.color, base.accent);
    expect(label.fontWeight, base.selectedWeight);

    final custom = _custom(base);
    expect(custom.selectionFill, _fill);
    expect(custom.selectedWeight, FontWeight.w800);
    expect(custom.menuSelectedFill, _menuFill);
    expect(custom.lerp(custom, 0.5).selectionFill, _fill);
  });

  testWidgets('a checked menu item uses the menu selection fill and weight', (tester) async {
    await tester.pumpWidget(
      _app(
        CommunityPopupMenuButton<String>(
          key: const ValueKey('menu'),
          itemBuilder: (menuContext) => [
            communityMenuItem(menuContext, value: 'a', label: '1 day', checked: true),
            communityMenuItem(menuContext, value: 'b', label: '3 days', checked: false),
          ],
        ),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('menu')));
    await tester.pumpAndSettle();

    final checked = tester.widget<Text>(find.text('1 day'));
    expect(checked.style!.fontWeight, FontWeight.w800);
    expect(
      find.ancestor(
        of: find.text('1 day'),
        matching: find.byWidgetPredicate(
          (w) => w is DecoratedBox && (w.decoration as BoxDecoration).color == _menuFill,
        ),
      ),
      findsOneWidget,
    );
    expect(tester.widget<Text>(find.text('3 days')).style!.fontWeight, isNot(FontWeight.w800));
  });

  testWidgets('a selected tag uses the selection fill, border and weight', (tester) async {
    await tester.pumpWidget(_app(CommunityTag(label: 'Bullish', selected: true, onTap: () {})));
    final chip = tester.widget<RawChip>(find.byType(RawChip));
    expect(chip.selectedColor, _fill);
    final style = CommunityStyle.of(tester.element(find.byType(RawChip)));
    expect(chip.side, style.selectionSide);
    expect(chip.labelStyle!.fontWeight, FontWeight.w800);
  });

  test('selection border and label colors can be neutral', () {
    final base = CommunityStyle.fallback(ThemeData());
    const grey = Color(0x73000000);
    const ink = Color(0xFF111111);
    final neutral = base.copyWith(selectedBorderColor: grey, selectedLabelColor: ink);
    expect(neutral.selectionSide, BorderSide(color: grey, width: base.borderWidth));
    expect(neutral.selectionLabel(const TextStyle()).color, ink);
    expect(neutral.lerp(neutral, 0.5).selectedBorderColor, grey);
    expect(base.selectionSide.color, base.accent);
  });
}
