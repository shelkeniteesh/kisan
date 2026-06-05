import 'package:kisan/domain/repositories/watchlist_repository.dart';

class RemoveWatchlistItemUseCase {
  final WatchlistRepository repository;

  RemoveWatchlistItemUseCase(this.repository);

  Future<void> call(String commodityId) async {
    await repository.removeWatchlistItem(commodityId);
  }
}

