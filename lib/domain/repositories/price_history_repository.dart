import 'package:kisan/domain/models/price_history.dart';

abstract class PriceHistoryRepository {
  Future<List<PriceHistory>> getPriceHistory(String commodityId);
  Future<List<PriceHistory>> getPriceHistoryForCommodities(List<String> commodityIds);
}

