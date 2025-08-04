import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_booking_app/blocs/home_bloc/home_event.dart';
import 'package:movie_booking_app/blocs/home_bloc/home_state.dart';
import 'package:movie_booking_app/constant/data_constant.dart';
import 'package:movie_booking_app/models/movie_info_model.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  List<MovieInfoModel> crouselMovieList = [];
  List<MovieInfoModel> topTrendingMovies = [];

  HomeBloc() : super(InitState()) {
    on<InitEvent>((event, emit) async {
      crouselMovieList.addAll(MOVELISTFORCROUSEL);
      topTrendingMovies.addAll(TRENDINGMOVIES);
      emit(UpdateUIState());
    });
  }
}
