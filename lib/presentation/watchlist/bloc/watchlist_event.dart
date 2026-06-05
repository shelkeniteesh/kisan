part of 'watchlist_bloc.dart';

abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object> get props => [];
}

class FetchWatchlistEvent extends WatchlistEvent {}

class AddToWatchlistEvent extends WatchlistEvent {
  final WatchlistItem item;

  const AddToWatchlistEvent(this.item);

  @override
  List<Object> get props => [item];
}

class RemoveFromWatchlistEvent extends WatchlistEvent {
  final String commodityId;

  const RemoveFromWatchlistEvent(this.commodityId);

  @override
  List<Object> get props => [commodityId];
}

