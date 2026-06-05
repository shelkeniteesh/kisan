import 'package:kisan/data/remote/api_service.dart';
import 'package:kisan/domain/models/price_history.dart';
import 'package:kisan/domain/repositories/price_history_repository.dart';

class PriceHistoryRepositoryImpl implements PriceHistoryRepository {
  final ApiService apiService;

  PriceHistoryRepositoryImpl(this.apiService);

  @override
  Future<List<PriceHistory>> getPriceHistory(String commodityId) async {
    final data = await apiService.getPriceHistory(commodityId);
    return data.map((item) => PriceHistory(
      commodityId: commodityId,
      date: DateTime.parse(item['date']),
      price: item['price'].toDouble(),
    )).toList();
  }

  @override
  Future<List<PriceHistory>> getPriceHistoryForCommodities(List<String> commodityIds) async {
    // For now, just return history for the first commodity in the list as a mock
    if (commodityIds.isEmpty) return [];
    return getPriceHistory(commodityIds.first);
  }
}

