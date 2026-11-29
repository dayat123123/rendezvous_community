import 'package:flutter/widgets.dart';
import 'package:rendezvous_community/src/app/community_scope.dart';
import 'package:rendezvous_community/src/features/instruments/domain/entities/market_instrument.dart';
import 'package:rendezvous_community/src/features/instruments/presentation/community_instruments.dart';
import 'package:rendezvous_community/src/features/stocks/domain/entities/stock_suggestion.dart';

typedef IdeaIndexCheck = bool Function(String code);

IdeaIndexCheck ideaIndexCheck(BuildContext context) {
  final instruments = CommunityInstruments.maybeOf(context);
  return (code) => instruments?.isIndex(code) ?? false;
}

Future<List<StockSuggestion>> ideaStockSuggestions(BuildContext context, String query, {int limit = 6}) async {
  final search = CommunityScope.maybeOf(context)?.callbacks.stockSearch;
  final isIndex = ideaIndexCheck(context);
  if (search == null || query.trim().isEmpty) return const [];
  final seen = <String>{};
  return [
    for (final s in await search(query))
      if (s.kind != MarketInstrumentKind.stockIndex && !isIndex(s.code) && seen.add(s.code.toUpperCase())) s,
  ].take(limit).toList();
}
