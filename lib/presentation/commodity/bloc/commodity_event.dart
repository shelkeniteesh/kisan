part of 'commodity_bloc.dart';

abstract class CommodityEvent extends Equatable {
  const CommodityEvent();

  @override
  List<Object> get props => [];
}

class FetchCommodityDetailsEvent extends CommodityEvent {
  final String commodityId;

  const FetchCommodityDetailsEvent(this.commodityId);

  @override
  List<Object> get props => [commodityId];
}

