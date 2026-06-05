import 'package:kisan/domain/models/commodity.dart';
import 'package:kisan/domain/repositories/commodity_repository.dart';

class GetCommoditiesUseCase {
  final CommodityRepository repository;

  GetCommoditiesUseCase(this.repository);

  Future<List<Commodity>> call() async {
    return await repository.getCommodities();
  }
}

