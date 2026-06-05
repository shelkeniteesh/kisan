import 'package:kisan/domain/models/market.dart';
import 'package:kisan/domain/repositories/market_repository.dart';

class GetMarketsByStateUseCase {
  final MarketRepository repository;

  GetMarketsByStateUseCase(this.repository);

  Future<List<Market>> call(String stateId) async {
    return await repository.getMarketsByState(stateId);
  }
}

