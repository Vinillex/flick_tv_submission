part of 'home_bloc.dart';

abstract class HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  
  HomeLoaded(this.homeData);

  final HomeData homeData;
}
