import 'package:rendezvous_community/src/features/idea/domain/entities/post_idea.dart';

double? _number(Object? value) => switch (value) {
  final num n => n.toDouble(),
  final String s => double.tryParse(s),
  _ => null,
};

int? _whole(Object? value) => _number(value)?.round();

DateTime? _date(Object? value) => value is String ? DateTime.tryParse(value) : null;

PostIdea? parsePostIdea(Object? json) {
  if (json is! Map) return null;
  final code = json['stock_code'];
  final direction = IdeaDirection.values.where((d) => d.name == json['direction']).firstOrNull;
  final status = IdeaStatus.parse(json['status'] as String?);
  final horizon = _whole(json['horizon_days']);
  if (code is! String || direction == null || status == null || horizon == null) return null;
  return PostIdea(
    stockCode: code,
    direction: direction,
    horizonDays: horizon,
    status: status,
    targetPrice: _whole(json['target_price']),
    stopPrice: _whole(json['stop_price']),
    voidReason: json['void_reason'] as String?,
    entryDate: _date(json['entry_date']),
    entryPrice: _number(json['entry_price']),
    daysUsed: _whole(json['days_used']) ?? 0,
    lastClose: _number(json['last_close']),
    lastCloseDate: _date(json['last_close_date']),
    lastChangePct: _number(json['last_change_pct']),
    resolvedDate: _date(json['resolved_date']),
    resultPrice: _number(json['result_price']),
    changePct: _number(json['change_pct']),
    closeRequested: json['close_requested'] == true,
    isFollowing: json['is_following'] == true,
    followerCount: _whole(json['follower_count']),
    canFollow: json['can_follow'] == true,
    canClose: json['can_close'] == true,
    createdAt: _date(json['created_at']),
  );
}

IdeaConfig parseIdeaConfig(Object? json) {
  if (json is! Map) return const IdeaConfig();
  final horizons = json['horizons'];
  return IdeaConfig(
    enabled: json['enabled'] == true,
    horizons: [
      if (horizons is List)
        for (final h in horizons)
          if (_whole(h) case final int days when days > 0) days,
    ],
    maxOpen: _whole(json['max_open']) ?? 0,
    entryCutoff: json['entry_cutoff'] as String?,
    openCount: _whole(json['open_count']) ?? 0,
    canCreate: json['can_create'] == true,
  );
}
