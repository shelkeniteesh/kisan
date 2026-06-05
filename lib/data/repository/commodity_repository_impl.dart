import 'package:kisan/data/remote/api_service.dart';
import 'package:kisan/domain/models/commodity.dart';
import 'package:kisan/domain/repositories/commodity_repository.dart';

class CommodityRepositoryImpl implements CommodityRepository {
  final ApiService apiService;

  CommodityRepositoryImpl(this.apiService);

  @override
  Future<List<Commodity>> getCommodities() async {
    final data = await apiService.getCommodities();
    return data.map((item) => Commodity(
      id: item['id'],
      name: item['name'],
      category: item['category'],
      imageUrl: item['imageUrl'],
    )).toList();
  }

  @override
  Future<Commodity?> getCommodityById(String id) async {
    final data = await apiService.getCommodityById(id);
    if (data == null) return null;
    return Commodity(
      id: data['id'],
      name: data['name'],
      category: data['category'],
      imageUrl: data['imageUrl'],
    );
  }
}

