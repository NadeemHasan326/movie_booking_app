import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_booking_app/blocs/movie_details_bloc/movie_details_event.dart';
import 'package:movie_booking_app/blocs/movie_details_bloc/movie_details_state.dart';
import 'package:movie_booking_app/models/movie_info_model.dart';
import 'package:movie_booking_app/services/stripe_payment_services.dart';

class MovieDetailsBloc extends Bloc<MovieDetailsEvent, MovieDetailsState> {
  MovieInfoModel movieInfoModel = MovieInfoModel();
  MovieDetailsBloc() : super(InitState()) {
    on<InitEvent>((event, emit) {
      movieInfoModel = event.movieInfoModel;
      emit(UIUpdateState());
    });
    on<MakePaymentEvent>((event, emit) async {
      await StripePaymentService.makePayment(
        amount: double.parse("${event.amount}"),
        currency: event.currency,
      );
    });
  }
}
