import 'package:get_it/get_it.dart';
import 'package:kisan/data/remote/api_service.dart';
import 'package:kisan/data/repository/commodity_repository_impl.dart';
import 'package:kisan/data/repository/market_repository_impl.dart';
import 'package:kisan/data/repository/watchlist_repository_impl.dart';
import 'package:kisan/data/repository/price_history_repository_impl.dart';
import 'package:kisan/domain/repositories/commodity_repository.dart';
import 'package:kisan/domain/repositories/market_repository.dart';
import 'package:kisan/domain/repositories/watchlist_repository.dart';
import 'package:kisan/domain/repositories/price_history_repository.dart';
import 'package:kisan/domain/usecases/add_watchlist_item_usecase.dart';
import 'package:kisan/domain/usecases/get_commodity_by_id_usecase.dart';
import 'package:kisan/domain/usecases/get_commodities_usecase.dart';
import 'package:kisan/domain/usecases/get_markets_by_state_usecase.dart';
import 'package:kisan/domain/usecases/get_markets_usecase.dart';
import 'package:kisan/domain/usecases/get_price_history_usecase.dart';
import 'package:kisan/domain/usecases/get_watchlist_usecase.dart';
import 'package:kisan/domain/usecases/remove_watchlist_item_usecase.dart';
import 'package:dio/dio.dart';
import 'package:kisan/core/navigation/app_router.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // External
  getIt.registerLazySingleton(() => Dio());

  // Navigation
  getIt.registerLazySingleton(() => AppRouter());

  // Api Service
  getIt.registerLazySingleton(() => ApiService());

  // Repositories
  getIt.registerLazySingleton<CommodityRepository>(
    () => CommodityRepositoryImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<MarketRepository>(
    () => MarketRepositoryImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<WatchlistRepository>(
    () => WatchlistRepositoryImpl(),
  );
  getIt.registerLazySingleton<PriceHistoryRepository>(
    () => PriceHistoryRepositoryImpl(getIt<ApiService>()),
  );

  // Use Cases
  getIt.registerLazySingleton(
      () => GetCommoditiesUseCase(getIt<CommodityRepository>()));
  getIt.registerLazySingleton(
      () => GetCommodityByIdUseCase(getIt<CommodityRepository>()));
  getIt.registerLazySingleton(
      () => GetMarketsUseCase(getIt<MarketRepository>()));
  getIt.registerLazySingleton(
      () => GetMarketsByStateUseCase(getIt<MarketRepository>()));
  getIt.registerLazySingleton(
      () => GetWatchlistUseCase(getIt<WatchlistRepository>()));
  getIt.registerLazySingleton(
      () => AddWatchlistItemUseCase(getIt<WatchlistRepository>()));
  getIt.registerLazySingleton(
      () => RemoveWatchlistItemUseCase(getIt<WatchlistRepository>()));
  getIt.registerLazySingleton(
      () => GetPriceHistoryUseCase(getIt<PriceHistoryRepository>()));
}
