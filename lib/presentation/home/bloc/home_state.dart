part of 'home_bloc.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<Commodity> commodities;
  // TODO: Add other data for home screen, like market summary, top gainers, etc.

  const HomeLoaded({required this.commodities});

  @override
  List<Object> get props => [commodities];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}

