import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kisan/domain/models/commodity.dart';
import 'package:kisan/domain/usecases/get_commodities_usecase.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetCommoditiesUseCase getCommoditiesUseCase;

  HomeBloc({required this.getCommoditiesUseCase}) : super(HomeInitial()) {
    on<FetchHomeDataEvent>(_onFetchHomeData);
  }

  Future<void> _onFetchHomeData(
    FetchHomeDataEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      final commodities = await getCommoditiesUseCase();
      emit(HomeLoaded(commodities: commodities));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}

