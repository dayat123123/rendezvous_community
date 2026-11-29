import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/src/features/feed/presentation/builders/community_feed_builders.dart';
import 'package:rendezvous_community/src/features/feed/presentation/builders/community_feed_details.dart';
import 'package:rendezvous_community/src/features/idea/domain/entities/post_idea.dart';
import 'package:rendezvous_community/src/features/idea/presentation/idea_stocks.dart';
import 'package:rendezvous_community/src/features/stocks/domain/entities/stock_suggestion.dart';
import 'package:rendezvous_community/src/shared/presentation/builders/community_shared_builders.dart';
import 'package:rendezvous_community/src/shared/presentation/builders/community_shared_details.dart';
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
    this.mentionedStocks = const [],
  });

  final IdeaDraft idea;
  final IdeaConfig config;
  final bool enabled;
  final ValueChanged<IdeaDraft> onChanged;
  final VoidCallback? onRemove;
  final List<String> mentionedStocks;

  @override
  State<IdeaEditor> createState() => _IdeaEditorState();
}

class _IdeaEditorState extends State<IdeaEditor> {
  late final _stock = TextEditingController(text: widget.idea.stockCode);
  late final _target = TextEditingController(text: widget.idea.targetPrice?.toString() ?? '');
  late final _stop = TextEditingController(text: widget.idea.stopPrice?.toString() ?? '');
  late IdeaDraft _idea = widget.idea;
  List<StockSuggestion> _suggestions = const [];
  Timer? _debounce;
  int _request = 0;

  @override
  void didUpdateWidget(IdeaEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    _idea = widget.idea;
    final code = widget.idea.stockCode;
    if (_stock.text.toUpperCase() != code.toUpperCase()) _stock.text = code;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _stock.dispose();
    _target.dispose();
    _stop.dispose();
    super.dispose();
  }

  void _change(IdeaDraft Function(IdeaDraft idea) update) {
    _idea = update(_idea);
    widget.onChanged(_idea);
  }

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

  @override
  Widget build(BuildContext context) {
    final l10n = context.communityL10n;
    final idea = widget.idea;
    final config = widget.config;
    final enabled = widget.enabled;
    final code = idea.code;
    final mentioned = widget.mentionedStocks;
    final mismatch = code.isNotEmpty && mentioned.isNotEmpty && !mentioned.contains(code);
    String? priceError(int? price) =>
        price == null || isIdxPrice(price) ? null : l10n.ideaProblemPrice(idxTickSize(price));
    String? tickHint(int? price) => price == null ? null : l10n.ideaTickHint(idxTickSize(price));
    final details = CommunityIdeaEditorDetails(
      idea: idea,
      enabled: enabled,
      title: l10n.ideaEditorTitle,
      openCountLabel: config.maxOpen > 0 ? l10n.ideaOpenCount(config.openCount, config.maxOpen) : null,
      stockController: _stock,
      stockLabel: l10n.ideaStockLabel,
      stockHint: l10n.ideaStockHint,
      stockError: code.isEmpty
          ? null
          : !ideaStockPattern.hasMatch(code)
          ? l10n.ideaProblemStock
          : ideaIndexCheck(context)(code)
          ? l10n.errorIdeaIndexNotAllowed
          : null,
      suggestions: _suggestions,
      onStockChanged: _onStockTyped,
      onPickStock: _pickStock,
      horizonLabel: l10n.ideaHorizonLabel,
      horizons: [for (final days in config.horizons) (days, l10n.ideaHorizonDays(days))],
      onHorizonChanged: (days) => _change((i) => i.copyWith(horizonDays: days)),
      targetController: _target,
      targetLabel: l10n.ideaTargetLabel,
      targetHint: tickHint(idea.targetPrice),
      targetError: priceError(idea.targetPrice),
      onTargetChanged: (text) => _change((i) => i.copyWith(targetPrice: int.tryParse(text))),
      stopController: _stop,
      stopLabel: l10n.ideaStopLabel,
      stopHint: tickHint(idea.stopPrice),
      stopError: priceError(idea.stopPrice),
      onStopChanged: (text) => _change((i) => i.copyWith(stopPrice: int.tryParse(text))),
      levelsError: idea.problem == IdeaDraftProblem.levels ? l10n.ideaProblemLevels : null,
      note: l10n.ideaComposeNote,
      disclaimer: l10n.ideaDisclaimer,
      removeLabel: l10n.ideaRemove,
      onRemove: enabled ? widget.onRemove : null,
      mentionedStocks: mentioned,
      mentionedLabel: l10n.ideaMentionedLabel,
      mismatchWarning: mismatch ? l10n.ideaStockMismatch(mentioned.map((c) => '\$$c').join(', '), code) : null,
    );
    return buildFeedPart((b) => b.ideaEditor, context, details, _DefaultIdeaEditor(details: details));
  }
}

class _DefaultIdeaEditor extends StatelessWidget {
  const _DefaultIdeaEditor({required this.details});

  final CommunityIdeaEditorDetails details;

  @override
  Widget build(BuildContext context) {
    final style = CommunityStyle.of(context);
    final spacing = style.spacing;
    final d = details;
    final border = OutlineInputBorder(borderRadius: style.radii.controlRadius, borderSide: style.borderSide);
    final digits = [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(7)];
    InputDecoration decoration(String label, {String? hint, String? helper, String? error, Widget? prefix}) =>
        InputDecoration(
          labelText: label,
          hintText: hint,
          helperText: helper,
          errorText: error,
          errorMaxLines: 2,
          isDense: true,
          prefixIcon: prefix,
          contentPadding: EdgeInsets.symmetric(horizontal: spacing.md, vertical: spacing.md),
          border: border,
          enabledBorder: border,
        );
    Widget price(
      Key key,
      TextEditingController controller,
      String label,
      ValueChanged<String> onChanged, {
      String? helper,
      String? error,
    }) => TextField(
      key: key,
      controller: controller,
      enabled: d.enabled,
      keyboardType: TextInputType.number,
      inputFormatters: digits,
      decoration: decoration(label, helper: helper, error: error),
      onChanged: onChanged,
    );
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
                Expanded(child: Text(d.title, style: style.typography.sectionTitle)),
                if (d.openCountLabel case final count?) Text(count, style: style.typography.meta),
                IconButton(
                  key: const ValueKey('idea-remove'),
                  tooltip: d.removeLabel,
                  color: style.textSecondary,
                  onPressed: d.onRemove,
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
                    controller: d.stockController,
                    enabled: d.enabled,
                    textCapitalization: TextCapitalization.characters,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp('[A-Za-z0-9]')),
                      LengthLimitingTextInputFormatter(12),
                    ],
                    decoration: decoration(
                      d.stockLabel,
                      hint: d.stockHint,
                      error: d.stockError,
                      prefix: Icon(Icons.search, size: 18, color: style.textSecondary),
                    ),
                    onChanged: d.onStockChanged,
                  ),
                  if (d.suggestions.isNotEmpty) IdeaStockSuggestions(details: d),
                  if (d.otherMentioned.isNotEmpty) ...[
                    SizedBox(height: spacing.xs),
                    Wrap(
                      spacing: spacing.xs,
                      runSpacing: spacing.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(d.mentionedLabel, style: style.typography.meta),
                        for (final code in d.otherMentioned)
                          ActionChip(
                            key: ValueKey('idea-mentioned-$code'),
                            label: Text('\$$code'),
                            onPressed: d.enabled ? () => d.onPickStock(StockSuggestion(code: code)) : null,
                          ),
                      ],
                    ),
                  ],
                  if (d.mismatchWarning case final warning?) ...[
                    SizedBox(height: spacing.xs),
                    Text(
                      warning,
                      key: const ValueKey('idea-stock-mismatch'),
                      style: style.typography.meta.copyWith(color: style.danger),
                    ),
                  ],
                  SizedBox(height: spacing.md),
                  Text(d.horizonLabel, style: style.typography.meta),
                  SizedBox(height: spacing.xs),
                  Wrap(
                    spacing: spacing.xs,
                    runSpacing: spacing.xs,
                    children: [
                      for (final (days, label) in d.horizons)
                        ChoiceChip(
                          key: ValueKey('idea-horizon-$days'),
                          label: Text(label),
                          selected: d.idea.horizonDays == days,
                          onSelected: d.enabled ? (_) => d.onHorizonChanged(days) : null,
                        ),
                    ],
                  ),
                  SizedBox(height: spacing.md),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: price(
                          const ValueKey('idea-target'),
                          d.targetController,
                          d.targetLabel,
                          d.onTargetChanged,
                          helper: d.targetHint,
                          error: d.targetError,
                        ),
                      ),
                      SizedBox(width: spacing.sm),
                      Expanded(
                        child: price(
                          const ValueKey('idea-stop'),
                          d.stopController,
                          d.stopLabel,
                          d.onStopChanged,
                          helper: d.stopHint,
                          error: d.stopError,
                        ),
                      ),
                    ],
                  ),
                  if (d.levelsError case final error?) ...[
                    SizedBox(height: spacing.xs),
                    Text(error, style: style.typography.meta.copyWith(color: style.danger)),
                  ],
                  SizedBox(height: spacing.md),
                  Text(d.note, style: style.typography.meta),
                  SizedBox(height: spacing.xs),
                  Text(d.disclaimer, style: style.typography.meta.copyWith(fontStyle: FontStyle.italic)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IdeaStockSuggestions extends StatelessWidget {
  const IdeaStockSuggestions({super.key, required this.details});

  final CommunityIdeaEditorDetails details;

  @override
  Widget build(BuildContext context) {
    final style = CommunityStyle.of(context);
    final d = details;
    return Padding(
      padding: EdgeInsets.only(top: style.spacing.xs),
      child: Material(
        key: const ValueKey('idea-stock-suggestions'),
        shape: RoundedRectangleBorder(borderRadius: style.radii.cardRadius, side: style.borderSide),
        color: style.surface,
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 240),
          child: ListView.builder(
            addAutomaticKeepAlives: false,
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(vertical: style.spacing.xs),
            itemCount: d.suggestions.length,
            itemBuilder: (context, i) {
              final stock = d.suggestions[i];
              final code = stock.code.toUpperCase();
              final row = CommunityComposerSuggestionDetails(
                kind: CommunitySuggestionKind.stock,
                title: '\$$code',
                subtitle: stock.name,
                leading: Icon(Icons.show_chart, color: style.textSecondary),
                highlighted: false,
                onSelect: () {
                  if (d.enabled) d.onPickStock(stock);
                },
              );
              return KeyedSubtree(
                key: ValueKey('idea-stock-$code'),
                child: buildSharedPart(
                  (b) => b.composerSuggestion,
                  context,
                  row,
                  ListTile(
                    dense: true,
                    leading: row.leading,
                    title: Text(row.title, style: style.typography.label),
                    subtitle: stock.name == null ? null : Text(stock.name!, style: style.typography.meta),
                    onTap: row.onSelect,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
