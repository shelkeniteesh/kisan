import 'package:kisan/domain/models/watchlist_item.dart';

abstract class WatchlistRepository {
  Future<List<WatchlistItem>> getWatchlistItems();
  Future<void> addWatchlistItem(WatchlistItem item);
  Future<void> removeWatchlistItem(String commodityId);
  Stream<List<WatchlistItem>> watchWatchlistItems();
}

