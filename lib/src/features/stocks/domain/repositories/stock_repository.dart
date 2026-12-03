import 'package:rendezvous_community/src/features/stocks/domain/entities/stock.dart';

abstract interface class StockRepository {
  Future<Stock?> getStock(String code);

  Future<void> watch(String code);

  Future<void> unwatch(String code);
}

abstract interface class StockWatchBatch {
  Future<void> watchMany(Iterable<String> codes);

  Future<void> unwatchMany(Iterable<String> codes);
}

final _stockWatchCode = RegExp(r'^[A-Z][A-Z0-9]{0,19}(-[A-Z0-9]{1,19})*$');

List<String> stockWatchCodes(Iterable<String> codes) {
  final seen = <String>{};
  return [
    for (final raw in codes)
      if (raw.trim().toUpperCase() case final code
          when code.length >= 2 && code.length <= 24 && _stockWatchCode.hasMatch(code) && seen.add(code))
        code,
  ];
}

extension StockRepositoryBatch on StockRepository {
  Future<void> watchMany(Iterable<String> codes) async {
    final self = this;
    if (self is StockWatchBatch) return self.watchMany(codes);
    for (final code in stockWatchCodes(codes)) {
      await watch(code);
    }
  }

  Future<void> unwatchMany(Iterable<String> codes) async {
    final self = this;
    if (self is StockWatchBatch) return self.unwatchMany(codes);
    for (final code in stockWatchCodes(codes)) {
      await unwatch(code);
    }
  }
}
