abstract interface class StockWatchSettings {
  Future<bool?> watchlistAutoWatch();

  Future<bool> setWatchlistAutoWatch(bool enabled);
}
