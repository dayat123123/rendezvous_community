import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/src/app/community_feature_scope.dart';
import 'package:rendezvous_community/src/features/idea/domain/entities/post_idea.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/entities/price_alert.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/repositories/price_alert_repository.dart';
import 'package:rendezvous_community/src/features/price_alerts/presentation/cubit/price_alert_form_cubit.dart';
import 'package:rendezvous_community/src/features/price_alerts/presentation/price_alert_texts.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/l10n.dart';
import 'package:rendezvous_community/src/shared/presentation/load_status.dart';
import 'package:rendezvous_community/src/shared/presentation/theme/community_style.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/community_sheet.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/state_views.dart';

Future<PriceAlert?> showPriceAlertSheet(BuildContext context, {required String stockCode, PriceAlert? alert}) async {
  final service = context.communityPriceAlerts;
  if (service == null) return null;
  final saved = await showCommunitySheet<PriceAlert>(
    context,
    isScrollControlled: true,
    builder: (_) => PriceAlertForm(repository: service.repository, stockCode: stockCode, alert: alert),
  );
  if (saved != null) unawaited(service.refresh());
  return saved;
}

class PriceAlertForm extends StatelessWidget {
  const PriceAlertForm({super.key, required this.repository, required this.stockCode, this.alert, this.onSaved});

  final PriceAlertRepository repository;
  final String stockCode;
  final PriceAlert? alert;
  final ValueChanged<PriceAlert>? onSaved;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => PriceAlertFormCubit(repository, stockCode: alert?.stockCode ?? stockCode, alert: alert)..load(),
    child: _PriceAlertFormBody(onSaved: onSaved),
  );
}

class _PriceAlertFormBody extends StatefulWidget {
  const _PriceAlertFormBody({this.onSaved});

  final ValueChanged<PriceAlert>? onSaved;

  @override
  State<_PriceAlertFormBody> createState() => _PriceAlertFormBodyState();
}

class _PriceAlertFormBodyState extends State<_PriceAlertFormBody> {
  final _target = TextEditingController();
  final _percent = TextEditingController();
  final _ref = TextEditingController();
  final _note = TextEditingController();

  static final _percentPattern = RegExp(r'^\d{0,3}([.,]\d?)?$');

  @override
  void dispose() {
    _target.dispose();
    _percent.dispose();
    _ref.dispose();
    _note.dispose();
    super.dispose();
  }

  void _fill(PriceAlertDraft draft) {
    final l10n = context.communityL10n;
    final percent = draft.percent;
    _target.text = draft.targetPrice?.toString() ?? '';
    _percent.text = percent == null ? '' : l10n.alertPercentInput(percent);
    _ref.text = draft.refPrice?.toString() ?? '';
    _note.text = draft.note;
  }

  Future<void> _save(PriceAlertFormCubit cubit) async {
    final saved = await cubit.save();
    if (saved == null || !mounted) return;
    final onSaved = widget.onSaved;
    if (onSaved != null) return onSaved(saved);
    Navigator.pop(context, saved);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PriceAlertFormCubit, PriceAlertFormState>(
      listenWhen: (a, b) =>
          (a.status != b.status && b.status == LoadStatus.ready) ||
          (a.draft.refPrice != b.draft.refPrice && int.tryParse(_ref.text) != b.draft.refPrice),
      listener: (context, state) {
        if (state.status == LoadStatus.ready && _target.text.isEmpty && _percent.text.isEmpty && _note.text.isEmpty) {
          _fill(state.draft);
        } else {
          _ref.text = state.draft.refPrice?.toString() ?? '';
        }
      },
      builder: (context, state) {
        final cubit = context.read<PriceAlertFormCubit>();
        final style = CommunityStyle.of(context);
        final spacing = style.spacing;
        final Widget body = switch (state.status) {
          LoadStatus.initial || LoadStatus.loading => SizedBox(
            height: 240,
            child: Center(
              child: SizedBox.square(dimension: 28, child: CircularProgressIndicator(color: style.accent)),
            ),
          ),
          LoadStatus.failure => SizedBox(
            height: 280,
            child: CommunityErrorView(error: state.loadError!, onRetry: cubit.load),
          ),
          LoadStatus.ready when !(state.config?.available ?? false) => SizedBox(
            height: 240,
            child: CommunityEmptyView(
              message: context.communityL10n.priceAlertsUnavailable,
              icon: style.icons.priceAlert,
            ),
          ),
          LoadStatus.ready => _fields(context, cubit, state),
        };
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(spacing.lg, 0, spacing.lg, spacing.lg),
              child: body,
            ),
          ),
        );
      },
    );
  }

  Widget _fields(BuildContext context, PriceAlertFormCubit cubit, PriceAlertFormState state) {
    final l10n = context.communityL10n;
    final style = CommunityStyle.of(context);
    final spacing = style.spacing;
    final meta = style.typography.meta;
    final danger = meta.copyWith(color: style.danger);
    final draft = state.draft;
    final config = state.config!;
    final enabled = !state.saving;
    final code = '\$${draft.code}';
    final border = OutlineInputBorder(borderRadius: style.radii.controlRadius, borderSide: style.borderSide);
    InputDecoration decoration(String label, {String? hint, String? helper, String? error}) => InputDecoration(
      labelText: label,
      hintText: hint,
      helperText: helper,
      helperMaxLines: 2,
      errorText: error,
      errorMaxLines: 2,
      isDense: true,
      contentPadding: EdgeInsets.symmetric(horizontal: spacing.md, vertical: spacing.md),
      border: border,
      enabledBorder: border,
    );
    String? priceError(int? price) =>
        price == null || isPriceAlertPrice(price) ? null : l10n.ideaProblemPrice(idxTickSize(price));
    String? tickHint(int? price) => price == null ? null : l10n.ideaTickHint(idxTickSize(price));
    Widget price(
      Key key,
      TextEditingController controller,
      String label,
      ValueChanged<int?> onChanged,
      int? value, {
      String? hint,
    }) => TextField(
      key: key,
      controller: controller,
      enabled: enabled,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(8)],
      decoration: decoration(
        label,
        helper: priceError(value) == null ? (hint ?? tickHint(value)) : null,
        error: priceError(value),
      ),
      onChanged: (text) => onChanged(int.tryParse(text)),
    );
    final percentText = _percent.text.trim();
    final percentField = TextField(
      key: const ValueKey('price-alert-percent'),
      controller: _percent,
      enabled: enabled,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        TextInputFormatter.withFunction((old, next) => _percentPattern.hasMatch(next.text) ? next : old),
      ],
      decoration: decoration(
        l10n.priceAlertPercentLabel,
        hint: l10n.priceAlertPercentHint,
        helper: draft.kind == PriceAlertKind.dayChange ? l10n.priceAlertDayChangeHint : null,
        error: percentText.isEmpty || isPriceAlertPercent(draft.percent) ? null : l10n.priceAlertProblemPercent,
      ),
      onChanged: (text) => cubit.setPercent(l10n.parseAlertPercent(text)),
    );
    final directions = Wrap(
      spacing: spacing.xs,
      runSpacing: spacing.xs,
      children: [
        for (final direction in PriceAlertDirection.values)
          ChoiceChip(
            key: ValueKey('price-alert-direction-${direction.name}'),
            label: Text(l10n.alertDirectionLabel(direction)),
            selected: draft.direction == direction,
            onSelected: enabled ? (_) => cubit.setDirection(direction) : null,
          ),
      ],
    );
    final error = state.error;
    return Column(
      key: const ValueKey('price-alert-form'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(end: CommunitySheetPresentation.isDialog(context) ? spacing.xl : 0),
          child: Text(
            cubit.editing ? l10n.priceAlertEditTitle(code) : l10n.priceAlertFormTitle(code),
            style: style.typography.title,
          ),
        ),
        SizedBox(height: spacing.xs),
        _QuoteLine(quote: state.quote),
        SizedBox(height: spacing.md),
        Text(l10n.priceAlertKindLabel, style: meta),
        SizedBox(height: spacing.xs),
        Wrap(
          spacing: spacing.xs,
          runSpacing: spacing.xs,
          children: [
            for (final kind in PriceAlertKind.values)
              ChoiceChip(
                key: ValueKey('price-alert-kind-${kind.wire}'),
                label: Text(l10n.alertKindLabel(kind)),
                selected: draft.kind == kind,
                onSelected: enabled ? (_) => cubit.setKind(kind) : null,
              ),
          ],
        ),
        SizedBox(height: spacing.md),
        switch (draft.kind) {
          PriceAlertKind.priceAbove || PriceAlertKind.priceBelow => price(
            const ValueKey('price-alert-target'),
            _target,
            l10n.priceAlertTargetLabel,
            cubit.setTarget,
            draft.targetPrice,
          ),
          PriceAlertKind.dayChange => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              percentField,
              SizedBox(height: spacing.sm),
              directions,
            ],
          ),
          PriceAlertKind.refChange => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              price(
                const ValueKey('price-alert-ref'),
                _ref,
                l10n.priceAlertRefLabel,
                cubit.setRef,
                draft.refPrice,
                hint: l10n.priceAlertRefHint,
              ),
              SizedBox(height: spacing.sm),
              percentField,
              SizedBox(height: spacing.sm),
              directions,
            ],
          ),
        },
        if (config.expiryDays.isNotEmpty) ...[
          SizedBox(height: spacing.md),
          Text(l10n.priceAlertExpiryLabel, style: meta),
          SizedBox(height: spacing.xs),
          Wrap(
            spacing: spacing.xs,
            runSpacing: spacing.xs,
            children: [
              for (final days in config.expiryDays)
                ChoiceChip(
                  key: ValueKey('price-alert-expiry-$days'),
                  label: Text(l10n.priceAlertExpiryDays(days)),
                  selected: draft.expiryDays == days,
                  onSelected: enabled ? (_) => cubit.setExpiry(days) : null,
                ),
            ],
          ),
        ],
        SizedBox(height: spacing.md),
        TextField(
          key: const ValueKey('price-alert-note'),
          controller: _note,
          enabled: enabled,
          maxLength: priceAlertNoteMaxLength,
          decoration: decoration(
            l10n.priceAlertNoteLabel,
            hint: l10n.priceAlertNoteHint,
            error: draft.problem == PriceAlertDraftProblem.note
                ? l10n.priceAlertProblemNote(priceAlertNoteMaxLength)
                : null,
          ),
          onChanged: cubit.setNote,
        ),
        if (state.excluded)
          Text(l10n.errorAlertStockExcluded, key: const ValueKey('price-alert-excluded'), style: danger)
        else if (state.limitReached)
          Text(l10n.priceAlertLimitReached(config.maxActive), key: const ValueKey('price-alert-limit'), style: danger)
        else if (config.maxActive > 0)
          Text(
            l10n.priceAlertActiveCount(config.activeCount, config.maxActive),
            key: const ValueKey('price-alert-count'),
            style: meta,
          ),
        if (error != null) ...[
          SizedBox(height: spacing.xs),
          Text(l10n.errorMessage(error), key: const ValueKey('price-alert-error'), style: danger),
        ],
        SizedBox(height: spacing.md),
        FilledButton(
          key: const ValueKey('price-alert-save'),
          style: style.primaryButtonStyle(),
          onPressed: state.canSave ? () => _save(cubit) : null,
          child: state.saving
              ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : Text(cubit.editing ? l10n.save : l10n.priceAlertSet),
        ),
        SizedBox(height: spacing.sm),
        Text(l10n.priceAlertDisclaimer, style: meta.copyWith(fontStyle: FontStyle.italic)),
      ],
    );
  }
}

class _QuoteLine extends StatelessWidget {
  const _QuoteLine({required this.quote});

  final PriceAlertQuote? quote;

  @override
  Widget build(BuildContext context) {
    final l10n = context.communityL10n;
    final style = CommunityStyle.of(context);
    final meta = style.typography.meta;
    final quote = this.quote;
    final last = quote?.last;
    if (quote == null || last == null) {
      return Text(l10n.priceAlertNoQuote, key: const ValueKey('price-alert-quote'), style: meta);
    }
    final change = quote.changePct;
    final day = quote.tradeDate;
    return Text.rich(
      key: const ValueKey('price-alert-quote'),
      TextSpan(
        children: [
          TextSpan(text: '${quote.isDaily ? l10n.priceAlertClosePrice : l10n.priceAlertLastPrice}  ', style: meta),
          TextSpan(text: l10n.alertPrice(last), style: style.typography.label),
          if (change != null) TextSpan(text: ' (${l10n.alertChange(change)})', style: style.typography.label),
          if (quote.isDaily && day != null) TextSpan(text: ' · ${l10n.alertDate(day)}', style: meta),
          if (quote.suspended) TextSpan(text: ' · ${l10n.priceAlertSuspended}', style: meta),
        ],
      ),
    );
  }
}
