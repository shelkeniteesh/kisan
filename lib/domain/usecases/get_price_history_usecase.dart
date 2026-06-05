import 'package:kisan/domain/models/price_history.dart';
import 'package:kisan/domain/repositories/price_history_repository.dart';

class GetPriceHistoryUseCase {
  final PriceHistoryRepository repository;

  GetPriceHistoryUseCase(this.repository);

  Future<List<PriceHistory>> call(String commodityId) async {
    return await repository.getPriceHistory(commodityId);
  }

  Future<List<PriceHistory>> callForCommodities(List<String> commodityIds) async {
    return await repository.getPriceHistoryForCommodities(commodityIds);
  }
}

