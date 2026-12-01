import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/entities/price_alert.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/repositories/price_alert_repository.dart';
import 'package:rendezvous_community/src/shared/presentation/load_status.dart';

part 'price_alert_form_cubit.freezed.dart';

@freezed
abstract class PriceAlertFormState with _$PriceAlertFormState {
  const factory PriceAlertFormState({
    required PriceAlertDraft draft,
    @Default(LoadStatus.initial) LoadStatus status,
    @Default(false) bool editingActive,
    PriceAlertConfig? config,
    PriceAlertQuote? quote,
    @Default(false) bool saving,
    PriceAlert? saved,
    Object? loadError,
    Object? error,
    @Default(0) int errorId,
  }) = _PriceAlertFormState;

  const PriceAlertFormState._();

  int get activeCount {
    final count = config?.activeCount ?? 0;
    return editingActive && count > 0 ? count - 1 : count;
  }

  bool get limitReached {
    final max = config?.maxActive ?? 0;
    return max > 0 && activeCount >= max;
  }

  bool get excluded => config?.excludes(draft.code) ?? false;

  int? get currentPrice {
    final last = quote?.last?.round();
    return isPriceAlertPrice(last) ? last : null;
  }

  bool get canSave =>
      status == LoadStatus.ready &&
      !saving &&
      (config?.available ?? false) &&
      !limitReached &&
      !excluded &&
      draft.isValid;
}

class PriceAlertFormCubit extends Cubit<PriceAlertFormState> {
  PriceAlertFormCubit(this._repository, {required String stockCode, this.alert})
    : super(
        PriceAlertFormState(
          draft: alert == null ? PriceAlertDraft(stockCode: stockCode) : PriceAlertDraft.fromAlert(alert),
          editingActive: alert?.isActive ?? false,
        ),
      );

  final PriceAlertRepository _repository;
  final PriceAlert? alert;

  bool get editing => alert != null;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading, loadError: null));
    final quote = _quote(state.draft.code);
    try {
      final config = await _repository.config();
      final current = await quote;
      if (isClosed) return;
      final expiry = state.draft.expiryDays;
      final keep = expiry != null && config.expiryDays.contains(expiry);
      final draft = keep ? state.draft : state.draft.copyWith(expiryDays: config.initialExpiry);
      final next = state.copyWith(status: LoadStatus.ready, config: config, quote: current);
      emit(next.copyWith(draft: _prefill(draft, next.currentPrice)));
    } catch (e) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure, loadError: e));
    }
  }

  Future<PriceAlertQuote?> _quote(String code) async {
    try {
      return await _repository.quote(code);
    } catch (_) {
      return null;
    }
  }

  PriceAlertDraft _prefill(PriceAlertDraft draft, int? price) =>
      draft.kind == PriceAlertKind.refChange && draft.refPrice == null && price != null
      ? draft.copyWith(refPrice: price)
      : draft;

  void change(PriceAlertDraft Function(PriceAlertDraft draft) update) {
    if (state.saving) return;
    emit(state.copyWith(draft: update(state.draft), error: null));
  }

  void setKind(PriceAlertKind kind) => change((d) => _prefill(d.copyWith(kind: kind), state.currentPrice));

  void setTarget(int? price) => change((d) => d.copyWith(targetPrice: price));

  void setPercent(double? percent) => change((d) => d.copyWith(percent: percent));

  void setDirection(PriceAlertDirection direction) => change((d) => d.copyWith(direction: direction));

  void setRef(int? price) => change((d) => d.copyWith(refPrice: price));

  void setExpiry(int days) => change((d) => d.copyWith(expiryDays: days));

  void setNote(String note) => change((d) => d.copyWith(note: note));

  Future<PriceAlert?> save() async {
    if (!state.canSave) return null;
    final draft = state.draft;
    emit(state.copyWith(saving: true, error: null));
    try {
      final current = alert;
      final saved = current == null ? await _repository.create(draft) : await _repository.update(current.id, draft);
      if (!isClosed) emit(state.copyWith(saving: false, saved: saved));
      return saved;
    } catch (e) {
      if (!isClosed) emit(state.copyWith(saving: false, error: e, errorId: state.errorId + 1));
      return null;
    }
  }
}
