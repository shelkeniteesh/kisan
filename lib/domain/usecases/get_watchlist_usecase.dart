import 'package:kisan/domain/models/watchlist_item.dart';
import 'package:kisan/domain/repositories/watchlist_repository.dart';

class GetWatchlistUseCase {
  final WatchlistRepository repository;

  GetWatchlistUseCase(this.repository);

  Future<List<WatchlistItem>> call() async {
    return await repository.getWatchlistItems();
  }

  Stream<List<WatchlistItem>> watchWatchlistItems() {
    return repository.watchWatchlistItems();
  }
}

