import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/src/features/idea/domain/entities/post_idea.dart';
import 'package:rendezvous_community/src/features/idea/presentation/idea_stocks.dart';
import 'package:rendezvous_community/src/features/stocks/domain/entities/stock_suggestion.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/l10n.dart';
import 'package:rendezvous_community/src/shared/presentation/theme/community_style.dart';

class IdeaEditor extends StatefulWidget {
  const IdeaEditor({
    super.key,
    required this.idea,
    required this.config,
    required this.enabled,
    required this.onChanged,
    this.onRemove,
  });

  final IdeaDraft idea;
  final IdeaConfig config;
  final bool enabled;
  final ValueChanged<IdeaDraft> onChanged;
  final VoidCallback? onRemove;

  @override
  State<IdeaEditor> createState() => _IdeaEditorState();
}

class _IdeaEditorState extends State<IdeaEditor> {
  late final _stock = TextEditingController(text: widget.idea.stockCode);
  late final _target = TextEditingController(text: widget.idea.targetPrice?.toString() ?? '');
  late final _stop = TextEditingController(text: widget.idea.stopPrice?.toString() ?? '');
  List<StockSuggestion> _suggestions = const [];
  Timer? _debounce;
  int _request = 0;

  @override
  void didUpdateWidget(IdeaEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync(_stock, widget.idea.stockCode);
  }

  void _sync(TextEditingController controller, String value) {
    if (controller.text.toUpperCase() != value.toUpperCase()) controller.text = value;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _stock.dispose();
    _target.dispose();
    _stop.dispose();
    super.dispose();
  }

  void _change(IdeaDraft Function(IdeaDraft idea) update) => widget.onChanged(update(widget.idea));

  void _onStockTyped(String text) {
    _change((i) => i.copyWith(stockCode: text.toUpperCase()));
    _debounce?.cancel();
    final request = ++_request;
    if (text.trim().isEmpty) {
      setState(() => _suggestions = const []);
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 250), () async {
      final results = await ideaStockSuggestions(context, text).catchError((Object _) => const <StockSuggestion>[]);
      if (mounted && request == _request) setState(() => _suggestions = results);
    });
  }

  void _pickStock(StockSuggestion stock) {
    _debounce?.cancel();
    _request++;
    final code = stock.code.toUpperCase();
    _stock.value = TextEditingValue(
      text: code,
      selection: TextSelection.collapsed(offset: code.length),
    );
    setState(() => _suggestions = const []);
    _change((i) => i.copyWith(stockCode: code));
  }

  String? _priceError(BuildContext context, int? price) {
    if (price == null || isIdxPrice(price)) return null;
    return context.communityL10n.ideaProblemPrice(idxTickSize(price));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.communityL10n;
    final style = CommunityStyle.of(context);
    final spacing = style.spacing;
    final idea = widget.idea;
    final config = widget.config;
    final enabled = widget.enabled;
    final border = OutlineInputBorder(borderRadius: style.radii.controlRadius, borderSide: style.borderSide);
    InputDecoration decoration(String label, {String? helper, String? error}) => InputDecoration(
      labelText: label,
      helperText: helper,
      errorText: error,
      errorMaxLines: 2,
      isDense: true,
      border: border,
      enabledBorder: border,
    );
    final code = idea.code;
    final stockError = code.isEmpty
        ? null
        : !ideaStockPattern.hasMatch(code)
        ? l10n.ideaProblemStock
        : ideaIndexCheck(context)(code)
        ? l10n.errorIdeaIndexNotAllowed
        : null;
    final levelsError = idea.problem == IdeaDraftProblem.levels ? l10n.ideaProblemLevels : null;
    final digits = [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(7)];
    Widget priceField(Key key, TextEditingController controller, String label, int? value, ValueChanged<int?> onSet) {
      return TextField(
        key: key,
        controller: controller,
        enabled: enabled,
        keyboardType: TextInputType.number,
        inputFormatters: digits,
        decoration: decoration(
          label,
          helper: value == null ? null : l10n.ideaTickHint(idxTickSize(value)),
          error: _priceError(context, value),
        ),
        onChanged: (text) => onSet(int.tryParse(text)),
      );
    }

    return DecoratedBox(
      key: const ValueKey('idea-editor'),
      decoration: style.cardDecoration(),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(spacing.md, spacing.xs, spacing.xs, spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.track_changes, size: 18, color: style.accent),
                SizedBox(width: spacing.sm),
                Expanded(child: Text(l10n.ideaEditorTitle, style: style.typography.sectionTitle)),
                if (config.maxOpen > 0)
                  Text(l10n.ideaOpenCount(config.openCount, config.maxOpen), style: style.typography.meta),
                IconButton(
                  key: const ValueKey('idea-remove'),
                  tooltip: l10n.ideaRemove,
                  color: style.textSecondary,
                  onPressed: enabled ? widget.onRemove : null,
                  icon: const Icon(Icons.close, size: 18),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(end: spacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: spacing.xs),
                  TextField(
                    key: const ValueKey('idea-stock'),
                    controller: _stock,
                    enabled: enabled,
                    textCapitalization: TextCapitalization.characters,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp('[A-Za-z0-9]')),
                      LengthLimitingTextInputFormatter(12),
                    ],
                    decoration: decoration(l10n.ideaStockLabel, error: stockError).copyWith(prefixText: r'$'),
                    onChanged: _onStockTyped,
                  ),
                  if (_suggestions.isNotEmpty)
                    Material(
                      key: const ValueKey('idea-stock-suggestions'),
                      shape: RoundedRectangleBorder(borderRadius: style.radii.cardRadius, side: style.borderSide),
                      color: style.surface,
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (final stock in _suggestions)
                            ListTile(
                              key: ValueKey('idea-stock-${stock.code.toUpperCase()}'),
                              dense: true,
                              leading: Icon(Icons.show_chart, color: style.textSecondary),
                              title: Text('\$${stock.code.toUpperCase()}', style: style.typography.label),
                              subtitle: stock.name == null ? null : Text(stock.name!, style: style.typography.meta),
                              onTap: enabled ? () => _pickStock(stock) : null,
                            ),
                        ],
                      ),
                    ),
                  SizedBox(height: spacing.md),
                  Text(l10n.ideaDirectionLabel, style: style.typography.meta),
                  SizedBox(height: spacing.xs),
                  Wrap(
                    spacing: spacing.xs,
                    children: [
                      for (final (direction, label, icon) in [
                        (IdeaDirection.bullish, l10n.sentimentBullish, Icons.trending_up),
                        (IdeaDirection.bearish, l10n.sentimentBearish, Icons.trending_down),
                      ])
                        ChoiceChip(
                          key: ValueKey('idea-direction-${direction.name}'),
                          avatar: Icon(icon, size: 16),
                          showCheckmark: false,
                          label: Text(label),
                          selected: idea.direction == direction,
                          onSelected: enabled ? (_) => _change((i) => i.copyWith(direction: direction)) : null,
                        ),
                    ],
                  ),
                  SizedBox(height: spacing.md),
                  Text(l10n.ideaHorizonLabel, style: style.typography.meta),
                  SizedBox(height: spacing.xs),
                  Wrap(
                    spacing: spacing.xs,
                    runSpacing: spacing.xs,
                    children: [
                      for (final days in config.horizons)
                        ChoiceChip(
                          key: ValueKey('idea-horizon-$days'),
                          label: Text(l10n.ideaHorizonDays(days)),
                          selected: idea.horizonDays == days,
                          onSelected: enabled ? (_) => _change((i) => i.copyWith(horizonDays: days)) : null,
                        ),
                    ],
                  ),
                  SizedBox(height: spacing.md),
                  priceField(
                    const ValueKey('idea-target'),
                    _target,
                    l10n.ideaTargetLabel,
                    idea.targetPrice,
                    (v) => _change((i) => i.copyWith(targetPrice: v)),
                  ),
                  SizedBox(height: spacing.sm),
                  priceField(
                    const ValueKey('idea-stop'),
                    _stop,
                    l10n.ideaStopLabel,
                    idea.stopPrice,
                    (v) => _change((i) => i.copyWith(stopPrice: v)),
                  ),
                  if (levelsError != null) ...[
                    SizedBox(height: spacing.xs),
                    Text(levelsError, style: style.typography.meta.copyWith(color: style.danger)),
                  ],
                  SizedBox(height: spacing.md),
                  Text(l10n.ideaComposeNote, style: style.typography.meta),
                  SizedBox(height: spacing.xs),
                  Text(l10n.ideaDisclaimer, style: style.typography.meta.copyWith(fontStyle: FontStyle.italic)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
