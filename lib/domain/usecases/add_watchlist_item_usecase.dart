import 'package:kisan/domain/models/watchlist_item.dart';
import 'package:kisan/domain/repositories/watchlist_repository.dart';

class AddWatchlistItemUseCase {
  final WatchlistRepository repository;

  AddWatchlistItemUseCase(this.repository);

  Future<void> call(WatchlistItem item) async {
    await repository.addWatchlistItem(item);
  }
}

