import 'package:kisan/domain/models/market.dart';

abstract class MarketRepository {
  Future<List<Market>> getMarkets();
  Future<List<Market>> getMarketsByState(String stateId);
  // TODO: Add methods for searching markets
}

