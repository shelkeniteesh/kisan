import 'package:kisan/domain/models/commodity.dart';
import 'package:kisan/domain/repositories/commodity_repository.dart';

class GetCommodityByIdUseCase {
  final CommodityRepository repository;

  GetCommodityByIdUseCase(this.repository);

  Future<Commodity?> call(String id) async {
    return await repository.getCommodityById(id);
  }
}

