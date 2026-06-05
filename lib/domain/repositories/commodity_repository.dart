import 'package:kisan/domain/models/commodity.dart';

abstract class CommodityRepository {
  Future<List<Commodity>> getCommodities();
  Future<Commodity?> getCommodityById(String id);
  // TODO: Add methods for searching commodities
}

