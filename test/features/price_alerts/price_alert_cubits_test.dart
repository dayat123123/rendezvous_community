import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/gen/community_localizations.dart';

import '../../support/price_alert_fakes.dart';

final _id = lookupCommunityLocalizations(const Locale('id'));

void main() {
  group('PriceAlertFormCubit', () {
    test('load picks the default expiry and keeps the quote', () async {
      final repository = FakePriceAlertRepository();
      final cubit = PriceAlertFormCubit(repository, stockCode: 'bbca');
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.status, LoadStatus.ready);
      expect(cubit.state.draft.code, 'BBCA');
      expect(cubit.state.draft.expiryDays, 30);
      expect(cubit.state.quote?.last, 10500);
      expect(cubit.state.currentPrice, 10500);
      expect(cubit.state.activeCount, 3);
      expect(cubit.state.canSave, isFalse);
    });

    test('switching to a reference alert prefills the current price', () async {
      final cubit = PriceAlertFormCubit(FakePriceAlertRepository(), stockCode: 'BBCA');
      addTearDown(cubit.close);
      await cubit.load();

      cubit.setKind(PriceAlertKind.refChange);
      expect(cubit.state.draft.refPrice, 10500);

      cubit.setRef(9000);
      cubit.setKind(PriceAlertKind.dayChange);
      cubit.setKind(PriceAlertKind.refChange);
      expect(cubit.state.draft.refPrice, 9000);
    });

    test('without a price the reference stays empty for the user to fill in', () async {
      final repository = FakePriceAlertRepository()..quoteValue = null;
      final cubit = PriceAlertFormCubit(repository, stockCode: 'NEWCO');
      addTearDown(cubit.close);
      await cubit.load();

      cubit.setKind(PriceAlertKind.refChange);

      expect(cubit.state.quote, isNull);
      expect(cubit.state.draft.refPrice, isNull);
    });

    test('save creates the alert from the draft', () async {
      final repository = FakePriceAlertRepository();
      final cubit = PriceAlertFormCubit(repository, stockCode: 'BBCA');
      addTearDown(cubit.close);
      await cubit.load();

      cubit
        ..setTarget(10750)
        ..setExpiry(7)
        ..setNote('cek laporan');
      expect(cubit.state.canSave, isTrue);
      final saved = await cubit.save();

      expect(saved?.stockCode, 'BBCA');
      expect(cubit.state.saved, saved);
      expect(repository.created.single.toJson(), {
        'stock_code': 'BBCA',
        'kind': 'price_above',
        'target_price': 10750,
        'expiry_days': 7,
        'note': 'cek laporan',
      });
    });

    test('editing calls update and keeps the alert expiry', () async {
      final repository = FakePriceAlertRepository();
      final alert = alertFrom(alertJson(id: 'a-5', kind: 'price_below', targetPrice: 9800, expiryDays: 90));
      final cubit = PriceAlertFormCubit(repository, stockCode: 'BBCA', alert: alert);
      addTearDown(cubit.close);
      await cubit.load();

      expect(cubit.editing, isTrue);
      expect(cubit.state.draft.expiryDays, 90);
      cubit.setTarget(9700);
      await cubit.save();

      expect(repository.updated.single.$1, 'a-5');
      expect(repository.updated.single.$2.targetPrice, 9700);
      expect(repository.created, isEmpty);
    });

    test('server errors are kept for the form and mapped to readable text', () async {
      final repository = FakePriceAlertRepository()
        ..saveError = const CommunityException(
          CommunityErrorKind.invalidInput,
          code: 'alert_already_met',
          message: r'Harga $BBCA sekarang 10.500, kondisi alert sudah terpenuhi',
        );
      final cubit = PriceAlertFormCubit(repository, stockCode: 'BBCA');
      addTearDown(cubit.close);
      await cubit.load();
      cubit.setTarget(10500);

      expect(await cubit.save(), isNull);
      expect(cubit.state.saving, isFalse);
      expect(cubit.state.errorId, 1);
      expect(_id.errorMessage(cubit.state.error!), r'Harga $BBCA sekarang 10.500, kondisi alert sudah terpenuhi');

      cubit.setTarget(10750);
      expect(cubit.state.error, isNull);
    });

    test('error codes map to the price alert texts', () {
      String text(String code, {CommunityErrorKind kind = CommunityErrorKind.invalidInput, String? message}) =>
          _id.errorMessage(CommunityException(kind, code: code, message: message));

      expect(text('alert_already_met', message: 'alert_already_met'), _id.errorAlertAlreadyMet);
      expect(text('price_alerts_disabled', kind: CommunityErrorKind.forbidden), _id.errorPriceAlertsDisabled);
      expect(text('invalid_alert_kind'), _id.errorInvalidPriceAlert);
      expect(text('alert_index_not_allowed'), _id.errorAlertIndexNotAllowed);
      expect(text('alert_stock_excluded'), _id.errorAlertStockExcluded);
      expect(text('invalid_alert_price'), _id.errorInvalidAlertPrice);
      expect(text('invalid_alert_percent'), _id.errorInvalidAlertPercent);
      expect(text('alert_ref_required'), _id.errorAlertRefRequired);
      expect(text('invalid_alert_ref'), _id.errorInvalidAlertRef);
      expect(text('invalid_alert_expiry'), _id.errorInvalidAlertExpiry);
      expect(text('invalid_alert_note'), _id.errorInvalidAlertNote);
      expect(text('price_alert_limit', kind: CommunityErrorKind.rateLimited), 'Batas alert aktif Anda sudah tercapai.');
      expect(text('price_alert_stock_limit', kind: CommunityErrorKind.rateLimited), _id.errorPriceAlertStockLimit);
      expect(text('price_alert_stocks_limit', kind: CommunityErrorKind.rateLimited), _id.errorPriceAlertStocksLimit);
      expect(text('rate_limited', kind: CommunityErrorKind.rateLimited), _id.errorRateLimited);
      expect(text('price_alert_not_found', kind: CommunityErrorKind.notFound), _id.errorPriceAlertNotFound);
    });

    test('a full quota blocks new alerts but not edits of an active one', () async {
      final repository = FakePriceAlertRepository(configValue: alertConfig.copyWith(activeCount: 20));
      final create = PriceAlertFormCubit(repository, stockCode: 'BBCA');
      addTearDown(create.close);
      await create.load();
      create.setTarget(10750);

      expect(create.state.limitReached, isTrue);
      expect(create.state.canSave, isFalse);
      expect(await create.save(), isNull);
      expect(repository.created, isEmpty);

      final edit = PriceAlertFormCubit(repository, stockCode: 'BBCA', alert: alertFrom(alertJson()));
      addTearDown(edit.close);
      await edit.load();
      expect(edit.state.limitReached, isFalse);
      expect(edit.state.canSave, isTrue);

      final reactivate = PriceAlertFormCubit(
        repository,
        stockCode: 'BBCA',
        alert: alertFrom(alertJson(status: 'expired')),
      );
      addTearDown(reactivate.close);
      await reactivate.load();
      expect(reactivate.state.limitReached, isTrue);
    });

    test('excluded stocks and a disabled feature cannot be saved', () async {
      final excluded = PriceAlertFormCubit(
        FakePriceAlertRepository(configValue: alertConfig.copyWith(excluded: ['BBCA'])),
        stockCode: 'BBCA',
      );
      addTearDown(excluded.close);
      await excluded.load();
      excluded.setTarget(10750);
      expect(excluded.state.excluded, isTrue);
      expect(excluded.state.canSave, isFalse);

      final disabled = PriceAlertFormCubit(
        FakePriceAlertRepository(configValue: alertConfig.copyWith(enabled: false)),
        stockCode: 'BBCA',
      );
      addTearDown(disabled.close);
      await disabled.load();
      disabled.setTarget(10750);
      expect(disabled.state.canSave, isFalse);
    });

    test('a failed config load can be retried', () async {
      final repository = FakePriceAlertRepository()..configError = const CommunityException(CommunityErrorKind.network);
      final cubit = PriceAlertFormCubit(repository, stockCode: 'BBCA');
      addTearDown(cubit.close);

      await cubit.load();
      expect(cubit.state.status, LoadStatus.failure);

      repository.configError = null;
      await cubit.load();
      expect(cubit.state.status, LoadStatus.ready);
    });
  });

  group('PriceAlertsCubit', () {
    test('loads a page per filter and stock, then the next page by cursor', () async {
      final repository = FakePriceAlertRepository(
        pageSize: 2,
        alerts: [
          alertFrom(alertJson(id: 'a-1')),
          alertFrom(alertJson(id: 'a-2', code: 'TLKM')),
          alertFrom(alertJson(id: 'a-3')),
          alertFrom(alertJson(id: 'h-1', status: 'triggered')),
        ],
      );
      final cubit = PriceAlertsCubit(repository, pageSize: 2);
      addTearDown(cubit.close);

      await cubit.load();
      expect(cubit.state.items.map((a) => a.id), ['a-1', 'a-2']);
      expect(cubit.state.hasMore, isTrue);

      await cubit.loadMore();
      expect(cubit.state.items.map((a) => a.id), ['a-1', 'a-2', 'a-3']);
      expect(cubit.state.hasMore, isFalse);
      expect(repository.requests, [
        (PriceAlertListFilter.active, null, null),
        (PriceAlertListFilter.active, null, '2'),
      ]);

      final stock = PriceAlertsCubit(repository, filter: PriceAlertListFilter.history, stockCode: 'BBCA');
      addTearDown(stock.close);
      await stock.load();
      expect(stock.state.items.map((a) => a.id), ['h-1']);
    });

    test('delete removes the alert and reports the change', () async {
      var changes = 0;
      final repository = FakePriceAlertRepository(alerts: [alertFrom(alertJson(id: 'a-1'))]);
      final cubit = PriceAlertsCubit(repository, onChanged: () => changes++);
      addTearDown(cubit.close);
      await cubit.load();

      expect(await cubit.delete(cubit.state.items.single), isTrue);

      expect(repository.deleted, ['a-1']);
      expect(cubit.state.items, isEmpty);
      expect(changes, 1);
    });

    test('reactivate re-arms with the same params and leaves the history list', () async {
      final history = alertFrom(
        alertJson(
          id: 'h-1',
          kind: 'ref_change',
          status: 'triggered',
          targetPrice: null,
          percent: 10,
          direction: 'down',
          refPrice: 9000,
          expiryDays: 180,
        ),
      );
      final repository = FakePriceAlertRepository(alerts: [history]);
      final cubit = PriceAlertsCubit(repository, filter: PriceAlertListFilter.history);
      addTearDown(cubit.close);
      await cubit.load();

      final active = await cubit.reactivate(history, expiryOptions: const [7, 30, 90]);

      expect(active?.isActive, isTrue);
      expect(cubit.state.items, isEmpty);
      final draft = repository.updated.single.$2;
      expect(repository.updated.single.$1, 'h-1');
      expect(draft.kind, PriceAlertKind.refChange);
      expect(draft.percent, 10);
      expect(draft.direction, PriceAlertDirection.down);
      expect(draft.refPrice, 9000);
      expect(draft.expiryDays, isNull);
    });

    test('a failed reactivation surfaces the error and keeps the item', () async {
      final history = alertFrom(alertJson(id: 'h-1', status: 'expired'));
      final repository = FakePriceAlertRepository(alerts: [history])
        ..saveError = const CommunityException(CommunityErrorKind.invalidInput, code: 'alert_already_met');
      final cubit = PriceAlertsCubit(repository, filter: PriceAlertListFilter.history);
      addTearDown(cubit.close);
      await cubit.load();

      expect(await cubit.reactivate(history), isNull);
      expect(cubit.state.actionErrorId, 1);
      expect(cubit.state.items.single.id, 'h-1');
    });
  });

  group('CommunityPriceAlerts', () {
    test('loads the config once while fresh and clears it for another user', () async {
      final repository = FakePriceAlertRepository();
      final service = CommunityPriceAlerts(repository);
      addTearDown(service.dispose);
      var notified = 0;
      service.addListener(() => notified++);

      await service.load();
      service.ensureLoaded();
      await Future<void>.delayed(Duration.zero);

      expect(service.available, isTrue);
      expect(repository.configCalls, 1);
      expect(notified, 1);

      service.onUserChanged('u-other');
      expect(service.config, isNull);
      expect(service.available, isFalse);

      repository.configValue = alertConfig.copyWith(activeCount: 4);
      await service.refresh();
      expect(service.config?.activeCount, 4);
    });
  });
}
