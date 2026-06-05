import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kisan/domain/models/watchlist_item.dart';
import 'package:kisan/domain/usecases/add_watchlist_item_usecase.dart';
import 'package:kisan/domain/usecases/get_watchlist_usecase.dart';
import 'package:kisan/domain/usecases/remove_watchlist_item_usecase.dart';

part 'watchlist_event.dart';
part 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final GetWatchlistUseCase getWatchlistUseCase;
  final AddWatchlistItemUseCase addWatchlistItemUseCase;
  final RemoveWatchlistItemUseCase removeWatchlistItemUseCase;

  WatchlistBloc({
    required this.getWatchlistUseCase,
    required this.addWatchlistItemUseCase,
    required this.removeWatchlistItemUseCase,
  }) : super(WatchlistInitial()) {
    on<FetchWatchlistEvent>(_onFetchWatchlist);
    on<AddToWatchlistEvent>(_onAddToWatchlist);
    on<RemoveFromWatchlistEvent>(_onRemoveFromWatchlist);
  }

  Future<void> _onFetchWatchlist(
    FetchWatchlistEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(WatchlistLoading());
    try {
      final items = await getWatchlistUseCase();
      emit(WatchlistLoaded(items: items));
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }

  Future<void> _onAddToWatchlist(
    AddToWatchlistEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    try {
      await addWatchlistItemUseCase(event.item);
      // Re-fetch to update state
      final items = await getWatchlistUseCase();
      emit(WatchlistLoaded(items: items));
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }

  Future<void> _onRemoveFromWatchlist(
    RemoveFromWatchlistEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    try {
      await removeWatchlistItemUseCase(event.commodityId);
      // Re-fetch to update state
      final items = await getWatchlistUseCase();
      emit(WatchlistLoaded(items: items));
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }
}

