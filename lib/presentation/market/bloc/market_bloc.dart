import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kisan/domain/models/market.dart';
import 'package:kisan/domain/usecases/get_markets_usecase.dart';

part 'market_event.dart';
part 'market_state.dart';

class MarketBloc extends Bloc<MarketEvent, MarketState> {
  final GetMarketsUseCase getMarketsUseCase;

  MarketBloc({required this.getMarketsUseCase}) : super(MarketInitial()) {
    on<FetchMarketsEvent>(_onFetchMarkets);
  }

  Future<void> _onFetchMarkets(
    FetchMarketsEvent event,
    Emitter<MarketState> emit,
  ) async {
    emit(MarketLoading());
    try {
      final markets = await getMarketsUseCase();
      emit(MarketLoaded(markets: markets));
    } catch (e) {
      emit(MarketError(e.toString()));
    }
  }
}

