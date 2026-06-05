import 'package:kisan/domain/models/market.dart';
import 'package:kisan/domain/repositories/market_repository.dart';

class GetMarketsUseCase {
  final MarketRepository repository;

  GetMarketsUseCase(this.repository);

  Future<List<Market>> call() async {
    return await repository.getMarkets();
  }
}

