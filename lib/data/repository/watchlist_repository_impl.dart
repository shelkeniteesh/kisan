import 'package:kisan/domain/models/watchlist_item.dart';
import 'package:kisan/domain/repositories/watchlist_repository.dart';

class WatchlistRepositoryImpl implements WatchlistRepository {
  final List<WatchlistItem> _watchlist = [];

  @override
  Future<List<WatchlistItem>> getWatchlistItems() async {
    return List.from(_watchlist);
  }

  @override
  Future<void> addWatchlistItem(WatchlistItem item) async {
    _watchlist.add(item);
  }

  @override
  Future<void> removeWatchlistItem(String commodityId) async {
    _watchlist.removeWhere((item) => item.commodityId == commodityId);
  }

  @override
  Stream<List<WatchlistItem>> watchWatchlistItems() async* {
    // This is a very simple implementation of a stream.
    // In a real app with Drift, this would be a real stream from the database.
    while (true) {
      yield List.from(_watchlist);
      await Future.delayed(const Duration(seconds: 1));
    }
  }
}

