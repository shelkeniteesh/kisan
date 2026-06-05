import 'package:kisan/data/remote/api_service.dart';
import 'package:kisan/domain/models/market.dart';
import 'package:kisan/domain/repositories/market_repository.dart';

class MarketRepositoryImpl implements MarketRepository {
  final ApiService apiService;

  MarketRepositoryImpl(this.apiService);

  @override
  Future<List<Market>> getMarkets() async {
    final data = await apiService.getMarkets();
    return data.map((item) => Market(
      id: item['id'],
      name: item['name'],
      district: item['district'],
      state: item['state'],
    )).toList();
  }

  @override
  Future<List<Market>> getMarketsByState(String stateId) async {
    // For now, just return all markets as a mock
    final markets = await getMarkets();
    return markets.where((m) => m.state == stateId).toList(); // This is a bit of a hack since stateId is used as state name here
  }
}

