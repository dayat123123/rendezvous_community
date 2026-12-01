import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:rendezvous_community/src/core/error/error_mapper.dart';
import 'package:rendezvous_community/src/core/logging/community_logger.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/entities/price_alert.dart';
import 'package:rendezvous_community/src/features/price_alerts/domain/repositories/price_alert_repository.dart';

class CommunityPriceAlerts extends ChangeNotifier {
  CommunityPriceAlerts(this.repository, {this.maxAge = const Duration(minutes: 5), DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final PriceAlertRepository repository;
  final Duration maxAge;
  final DateTime Function() _clock;
  PriceAlertConfig? _config;
  DateTime? _loadedAt;
  DateTime? _failedAt;
  Future<void>? _loading;
  int _generation = 0;

  PriceAlertConfig? get config => _config;

  bool get available => _config?.available ?? false;

  bool get _stale {
    final now = _clock();
    final failed = _failedAt;
    if (failed != null && now.difference(failed) < const Duration(minutes: 1)) return false;
    final at = _loadedAt;
    return at == null || now.difference(at) > maxAge;
  }

  void ensureLoaded() {
    if (_loading != null || !_stale) return;
    unawaited(load());
  }

  Future<void> load() => _loading ??= _fetch().whenComplete(() => _loading = null);

  Future<void> refresh() async {
    await _loading;
    await load();
  }

  void accept(PriceAlertConfig config) {
    _generation++;
    final changed = config != _config;
    _config = config;
    _loadedAt = _clock();
    _failedAt = null;
    if (changed) notifyListeners();
  }

  void onUserChanged(String? userId) {
    _generation++;
    _loadedAt = null;
    _failedAt = null;
    if (_config == null) return;
    _config = null;
    notifyListeners();
  }

  Future<void> _fetch() async {
    final generation = _generation;
    try {
      final config = await repository.config();
      if (generation == _generation) accept(config);
    } catch (e) {
      final mapped = mapError(e);
      if (generation == _generation) _failedAt = _clock();
      CommunityLoggers.feed.event(
        Level.INFO,
        'Price alert config is unavailable',
        fields: {'kind': mapped.kind, 'code': mapped.code},
      );
    }
  }
}
