part of 'commodity_bloc.dart';

abstract class CommodityState extends Equatable {
  const CommodityState();

  @override
  List<Object> get props => [];
}

class CommodityInitial extends CommodityState {}

class CommodityLoading extends CommodityState {}

class CommodityLoaded extends CommodityState {
  final Commodity commodity;

  const CommodityLoaded({required this.commodity});

  @override
  List<Object> get props => [commodity];
}

class CommodityError extends CommodityState {
  final String message;

  const CommodityError(this.message);

  @override
  List<Object> get props => [message];
}

