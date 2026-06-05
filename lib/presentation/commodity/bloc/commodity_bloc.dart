import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kisan/domain/models/commodity.dart';
import 'package:kisan/domain/usecases/get_commodity_by_id_usecase.dart';

part 'commodity_event.dart';
part 'commodity_state.dart';

class CommodityBloc extends Bloc<CommodityEvent, CommodityState> {
  final GetCommodityByIdUseCase getCommodityByIdUseCase;

  CommodityBloc({required this.getCommodityByIdUseCase}) : super(CommodityInitial()) {
    on<FetchCommodityDetailsEvent>(_onFetchCommodityDetails);
  }

  Future<void> _onFetchCommodityDetails(
    FetchCommodityDetailsEvent event,
    Emitter<CommodityState> emit,
  ) async {
    emit(CommodityLoading());
    try {
      final commodity = await getCommodityByIdUseCase(event.commodityId);
      if (commodity != null) {
        emit(CommodityLoaded(commodity: commodity));
      } else {
        emit(const CommodityError('Commodity not found'));
      }
    } catch (e) {
      emit(CommodityError(e.toString()));
    }
  }
}

