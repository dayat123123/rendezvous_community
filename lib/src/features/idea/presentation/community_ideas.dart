import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:logging/logging.dart';
import 'package:rendezvous_community/src/app/community_scope.dart';
import 'package:rendezvous_community/src/core/error/error_mapper.dart';
import 'package:rendezvous_community/src/core/logging/community_logger.dart';
import 'package:rendezvous_community/src/features/idea/domain/entities/post_idea.dart';
import 'package:rendezvous_community/src/features/idea/domain/repositories/idea_repository.dart';

class CommunityIdeas extends ChangeNotifier {
  CommunityIdeas([this._repository, this.maxAge = const Duration(minutes: 5), DateTime Function()? clock])
    : _clock = clock ?? DateTime.now;

  static final _bySource = Expando<CommunityIdeas>();

  static CommunityIdeas forSource(Object source) =>
      _bySource[source] ??= CommunityIdeas(source is IdeaRepository ? source : null);

  static CommunityIdeas? maybeOf(BuildContext context) {
    final dependencies = CommunityScope.maybeOf(context);
    if (dependencies == null) return null;
    return forSource(dependencies.feed)..ensureLoaded();
  }

  final IdeaRepository? _repository;
  final Duration maxAge;
  final DateTime Function() _clock;
  IdeaConfig? _config;
  DateTime? _loadedAt;
  DateTime? _failedAt;
  Future<void>? _loading;

  IdeaConfig? get config => _config;

  bool get available => (_config?.canCreate ?? false) && _config!.horizons.isNotEmpty;

  bool get _stale {
    final now = _clock();
    final failed = _failedAt;
    if (failed != null && now.difference(failed) < const Duration(minutes: 1)) return false;
    final at = _loadedAt;
    return at == null || now.difference(at) > maxAge;
  }

  void ensureLoaded() {
    if (_repository == null || _loading != null || !_stale) return;
    unawaited(load());
  }

  Future<void> load() {
    final repository = _repository;
    if (repository == null) return Future.value();
    return _loading ??= _fetch(repository).whenComplete(() => _loading = null);
  }

  Future<void> _fetch(IdeaRepository repository) async {
    try {
      final config = await repository.ideaConfig();
      final changed = config != _config;
      _config = config;
      _loadedAt = _clock();
      _failedAt = null;
      if (changed) notifyListeners();
    } catch (e) {
      final mapped = mapError(e);
      _failedAt = _clock();
      CommunityLoggers.feed.event(
        Level.INFO,
        'Idea config is unavailable',
        fields: {'kind': mapped.kind, 'code': mapped.code},
      );
    }
  }
}
