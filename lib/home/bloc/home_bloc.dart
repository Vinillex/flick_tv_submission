import 'dart:convert';
import 'package:flick_tv_submission/home/data/home_data_source.dart';
import 'package:flick_tv_submission/home/model/category_model.dart';
import 'package:flick_tv_submission/home/model/home_model.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeLoading()) {
    on<LoadHomeData>(_onLoadHomeData);
  }

  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    final homeData = await HomeDataSource().getHomeData();
    emit(HomeLoaded(homeData));
  }
}
