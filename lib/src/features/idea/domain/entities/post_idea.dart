import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rendezvous_community/src/features/feed/domain/entities/post.dart';

part 'post_idea.freezed.dart';

enum IdeaDirection {
  bullish,
  bearish;

  Sentiment get sentiment => this == bullish ? Sentiment.bullish : Sentiment.bearish;
}

enum IdeaStatus {
  pending('pending'),
  open('open'),
  targetHit('target_hit'),
  stopHit('stop_hit'),
  expired('expired'),
  closed('closed'),
  voided('void');

  const IdeaStatus(this.wire);
  final String wire;

  bool get isActive => this == pending || this == open;

  static IdeaStatus? parse(String? wire) => values.where((s) => s.wire == wire).firstOrNull;
}

int idxTickSize(num price) => price < 200
    ? 1
    : price < 500
    ? 2
    : price < 2000
    ? 5
    : price < 5000
    ? 10
    : 25;

bool isIdxPrice(int price) => price > 0 && price % idxTickSize(price) == 0;

final ideaStockPattern = RegExp(r'^[A-Z][A-Z0-9]{1,11}$');

@freezed
abstract class PostIdea with _$PostIdea {
  const factory PostIdea({
    required String stockCode,
    required IdeaDirection direction,
    required int horizonDays,
    required IdeaStatus status,
    int? targetPrice,
    int? stopPrice,
    String? voidReason,
    DateTime? entryDate,
    double? entryPrice,
    @Default(0) int daysUsed,
    double? lastClose,
    DateTime? lastCloseDate,
    double? lastChangePct,
    DateTime? resolvedDate,
    double? resultPrice,
    double? changePct,
    @Default(false) bool closeRequested,
    @Default(false) bool isFollowing,
    int? followerCount,
    @Default(false) bool canFollow,
    @Default(false) bool canClose,
    DateTime? createdAt,
  }) = _PostIdea;
}

enum IdeaDraftProblem { stock, targetPrice, stopPrice, levels }

@freezed
abstract class IdeaDraft with _$IdeaDraft {
  const factory IdeaDraft({
    @Default('') String stockCode,
    @Default(IdeaDirection.bullish) IdeaDirection direction,
    required int horizonDays,
    int? targetPrice,
    int? stopPrice,
  }) = _IdeaDraft;

  const IdeaDraft._();

  String get code => stockCode.trim().toUpperCase();

  IdeaDraftProblem? get problem {
    final target = targetPrice;
    final stop = stopPrice;
    if (!ideaStockPattern.hasMatch(code)) return IdeaDraftProblem.stock;
    if (target != null && !isIdxPrice(target)) return IdeaDraftProblem.targetPrice;
    if (stop != null && !isIdxPrice(stop)) return IdeaDraftProblem.stopPrice;
    if (target != null && stop != null) {
      final bullish = direction == IdeaDirection.bullish;
      if (bullish ? stop >= target : stop <= target) return IdeaDraftProblem.levels;
    }
    return null;
  }

  bool get isValid => problem == null;

  Map<String, Object?> toJson() => {
    'stock_code': code,
    'direction': direction.name,
    'horizon_days': horizonDays,
    'target_price': targetPrice,
    'stop_price': stopPrice,
  };
}

@freezed
abstract class IdeaConfig with _$IdeaConfig {
  const factory IdeaConfig({
    @Default(false) bool enabled,
    @Default(<int>[]) List<int> horizons,
    @Default(0) int maxOpen,
    String? entryCutoff,
    @Default(0) int openCount,
    @Default(false) bool canCreate,
  }) = _IdeaConfig;
}
