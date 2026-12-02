import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/src/app/community_feature_scope.dart';
import 'package:rendezvous_community/src/app/community_scope.dart';
import 'package:rendezvous_community/src/app/community_scroll.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/entities/price_alert.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/services/community_price_alerts.dart';
import 'package:rendezvous_community/src/features/price_alerts/presentation/cubit/price_alerts_cubit.dart';
import 'package:rendezvous_community/src/features/price_alerts/presentation/price_alert_texts.dart';
import 'package:rendezvous_community/src/features/price_alerts/presentation/widgets/price_alert_form.dart';
import 'package:rendezvous_community/src/features/trade_share/presentation/cubit/trade_list_state.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/l10n.dart';
import 'package:rendezvous_community/src/shared/presentation/load_status.dart';
import 'package:rendezvous_community/src/shared/presentation/theme/community_style.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/community_divider.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/feedback.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/state_views.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/community_selected_chip.dart';

class CommunityPriceAlertsPage extends StatelessWidget {
  const CommunityPriceAlertsPage({super.key, this.stockCode, this.initialFilter = PriceAlertListFilter.active});

  final String? stockCode;
  final PriceAlertListFilter initialFilter;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.communityL10n.priceAlertsTitle)),
    body: SafeArea(
      top: false,
      child: CommunityPriceAlertList(stockCode: stockCode, initialFilter: initialFilter),
    ),
  );
}

class CommunityPriceAlertList extends StatefulWidget {
  const CommunityPriceAlertList({super.key, this.stockCode, this.initialFilter = PriceAlertListFilter.active});

  final String? stockCode;
  final PriceAlertListFilter initialFilter;

  @override
  State<CommunityPriceAlertList> createState() => _CommunityPriceAlertListState();
}

class _CommunityPriceAlertListState extends State<CommunityPriceAlertList> {
  late PriceAlertListFilter _filter = widget.initialFilter == PriceAlertListFilter.history
      ? PriceAlertListFilter.history
      : PriceAlertListFilter.active;
  late String? _stock = _normalize(widget.stockCode);
  int _version = 0;

  static String? _normalize(String? code) {
    final upper = code?.trim().toUpperCase();
    return upper == null || upper.isEmpty ? null : upper;
  }

  Future<void> _create(String code) async {
    final l10n = context.communityL10n;
    final saved = await showPriceAlertSheet(context, stockCode: code);
    if (saved == null || !mounted) return;
    setState(() {
      _filter = PriceAlertListFilter.active;
      _version++;
    });
    showCommunityMessage(context, l10n.priceAlertCreated('\$${saved.stockCode}'));
  }

  @override
  Widget build(BuildContext context) {
    final service = context.communityPriceAlerts?..ensureLoaded();
    final l10n = context.communityL10n;
    final style = CommunityStyle.of(context);
    final spacing = style.spacing;
    if (service == null) return CommunityEmptyView(message: l10n.priceAlertsUnavailable, icon: style.icons.priceAlert);
    final stock = _stock;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(spacing.lg, spacing.md, spacing.lg, spacing.sm),
          child: Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final filter in const [PriceAlertListFilter.active, PriceAlertListFilter.history])
                ChoiceChip(
                  key: ValueKey('price-alerts-${filter.name}'),
                  selected: _filter == filter,
                  label: Text(filter == PriceAlertListFilter.active ? l10n.priceAlertsActive : l10n.priceAlertsHistory),
                  onSelected: (_) => setState(() => _filter = filter),
                ),
              if (stock != null)
                CommunitySelectedChip(
                  key: const ValueKey('price-alerts-stock'),
                  label: '\$$stock',
                  onRemove: () => setState(() => _stock = null),
                ),
              if (stock != null)
                ListenableBuilder(
                  listenable: service,
                  builder: (context, _) => service.available
                      ? TextButton.icon(
                          key: const ValueKey('price-alerts-create'),
                          onPressed: () => _create(stock),
                          icon: Icon(style.icons.priceAlert, size: 18),
                          label: Text(l10n.priceAlertSet),
                        )
                      : const SizedBox.shrink(),
                ),
            ],
          ),
        ),
        Expanded(
          child: _PriceAlertListView(
            key: ValueKey((_filter, stock, _version)),
            service: service,
            filter: _filter,
            stockCode: stock,
          ),
        ),
      ],
    );
  }
}

class _PriceAlertListView extends StatelessWidget {
  const _PriceAlertListView({super.key, required this.service, required this.filter, this.stockCode});

  final CommunityPriceAlerts service;
  final PriceAlertListFilter filter;
  final String? stockCode;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => PriceAlertsCubit(
      service.repository,
      filter: filter,
      stockCode: stockCode,
      onChanged: () => unawaited(service.refresh()),
    )..load(),
    child: BlocConsumer<PriceAlertsCubit, TradeListState<PriceAlert>>(
      listenWhen: (a, b) => a.actionErrorId != b.actionErrorId,
      listener: (context, state) => showCommunityError(context, state.actionError!),
      builder: (context, state) {
        final l10n = context.communityL10n;
        final style = CommunityStyle.of(context);
        final cubit = context.read<PriceAlertsCubit>();
        switch (state.status) {
          case LoadStatus.initial || LoadStatus.loading:
            return const CommunityLoadingView();
          case LoadStatus.failure:
            return CommunityErrorView(error: state.error!, onRetry: cubit.load);
          case LoadStatus.ready:
            break;
        }
        if (state.items.isEmpty) {
          return CommunityEmptyView(
            message: filter == PriceAlertListFilter.history ? l10n.priceAlertsHistoryEmpty : l10n.priceAlertsEmpty,
            icon: style.icons.priceAlert,
          );
        }
        return NotificationListener<ScrollEndNotification>(
          onNotification: (n) {
            if (n.metrics.extentAfter < 300) cubit.loadMore();
            return false;
          },
          child: RefreshIndicator(
            onRefresh: cubit.refresh,
            child: CommunityScrollArea(
              child: ListView.separated(
                addAutomaticKeepAlives: false,
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: state.items.length + (state.loadingMore ? 1 : 0),
                separatorBuilder: (_, _) => const CommunityDivider(),
                itemBuilder: (context, index) {
                  if (index >= state.items.length) {
                    return Padding(
                      padding: EdgeInsets.all(style.spacing.md),
                      child: const Center(
                        child: SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)),
                      ),
                    );
                  }
                  final alert = state.items[index];
                  return _PriceAlertItem(alert: alert, busy: state.busy.contains(alert.id), service: service);
                },
              ),
            ),
          ),
        );
      },
    ),
  );
}

class _PriceAlertItem extends StatelessWidget {
  const _PriceAlertItem({required this.alert, required this.busy, required this.service});

  final PriceAlert alert;
  final bool busy;
  final CommunityPriceAlerts service;

  @override
  Widget build(BuildContext context) {
    final l10n = context.communityL10n;
    final cubit = context.read<PriceAlertsCubit>();
    final idle = !busy;
    return PriceAlertTile(
      alert: alert,
      busy: busy,
      onOpenStock: () => CommunityNavigator.openStock(context, alert.stockCode, source: 'price_alert'),
      onEdit: alert.isActive && idle
          ? () async {
              final saved = await showPriceAlertSheet(context, stockCode: alert.stockCode, alert: alert);
              if (saved == null || !context.mounted) return;
              cubit.saved(saved);
              showCommunityMessage(context, l10n.priceAlertUpdated);
            }
          : null,
      onReactivate: !alert.isActive && idle
          ? () async {
              final saved = await cubit.reactivate(alert, expiryOptions: service.config?.expiryDays);
              if (saved != null && context.mounted) showCommunityMessage(context, l10n.priceAlertReactivated);
            }
          : null,
      onDelete: idle
          ? () async {
              final ok = await confirmCommunityAction(
                context,
                l10n.priceAlertDeleteConfirm,
                confirmLabel: l10n.delete,
                destructive: true,
              );
              if (!ok || !context.mounted) return;
              if (await cubit.delete(alert) && context.mounted) showCommunityMessage(context, l10n.priceAlertDeleted);
            }
          : null,
    );
  }
}

class PriceAlertTile extends StatelessWidget {
  const PriceAlertTile({
    super.key,
    required this.alert,
    this.busy = false,
    this.onOpenStock,
    this.onEdit,
    this.onReactivate,
    this.onDelete,
  });

  final PriceAlert alert;
  final bool busy;
  final VoidCallback? onOpenStock;
  final VoidCallback? onEdit;
  final VoidCallback? onReactivate;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.communityL10n;
    final style = CommunityStyle.of(context);
    final spacing = style.spacing;
    final meta = style.typography.meta;
    final id = alert.id;
    final last = alert.quote?.last;
    final refChange = alert.refChange;
    final expiresAt = alert.expiresAt;
    final triggered = l10n.alertTriggered(alert);
    final voidReason = alert.status == PriceAlertStatus.voided ? l10n.alertVoidReason(alert.voidReason) : null;
    final note = alert.note;
    final now = [
      if (last != null) l10n.priceAlertNow(l10n.alertPrice(last)),
      if (alert.kind == PriceAlertKind.refChange && refChange != null)
        l10n.priceAlertSinceRef(l10n.alertChange(refChange)),
    ].join(' · ');
    final expiry = expiresAt == null
        ? null
        : alert.isActive
        ? l10n.priceAlertExpiresOn(l10n.alertDate(expiresAt))
        : alert.status == PriceAlertStatus.expired
        ? l10n.priceAlertEndedOn(l10n.alertDate(expiresAt))
        : null;
    return InkWell(
      key: ValueKey('price-alert-$id'),
      onTap: onOpenStock,
      child: Padding(
        padding: EdgeInsets.fromLTRB(spacing.lg, spacing.md, spacing.lg, spacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Text('\$${alert.stockCode}', style: style.typography.sectionTitle)),
                DecoratedBox(
                  decoration: ShapeDecoration(
                    color: alert.isActive ? style.accentMuted : style.pill,
                    shape: const StadiumBorder(),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: spacing.sm, vertical: spacing.xxs),
                    child: Text(
                      l10n.alertStatusLabel(alert.status),
                      key: ValueKey('price-alert-status-$id'),
                      style: meta.copyWith(color: alert.isActive ? style.accent : style.onPill),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: spacing.xxs),
            Text(l10n.alertCondition(alert), key: ValueKey('price-alert-condition-$id'), style: style.typography.label),
            if (now.isNotEmpty) Text(now, key: ValueKey('price-alert-now-$id'), style: meta),
            ?_line(triggered, ValueKey('price-alert-triggered-$id'), meta),
            ?_line(voidReason, ValueKey('price-alert-void-$id'), meta),
            ?_line(expiry, ValueKey('price-alert-expiry-$id'), meta),
            ?_line(note, ValueKey('price-alert-note-$id'), meta.copyWith(fontStyle: FontStyle.italic)),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: busy
                  ? Padding(
                      padding: EdgeInsets.all(spacing.sm),
                      child: const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)),
                    )
                  : Wrap(
                      spacing: spacing.xs,
                      children: [
                        if (onEdit != null)
                          TextButton(
                            key: ValueKey('price-alert-edit-$id'),
                            onPressed: onEdit,
                            child: Text(l10n.editAction),
                          ),
                        if (onReactivate != null)
                          TextButton(
                            key: ValueKey('price-alert-reactivate-$id'),
                            onPressed: onReactivate,
                            child: Text(l10n.priceAlertReactivate),
                          ),
                        if (onDelete != null)
                          TextButton(
                            key: ValueKey('price-alert-delete-$id'),
                            style: TextButton.styleFrom(foregroundColor: style.danger),
                            onPressed: onDelete,
                            child: Text(l10n.delete),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget? _line(String? text, Key key, TextStyle textStyle) =>
      text == null || text.isEmpty ? null : Text(text, key: key, style: textStyle);
}
