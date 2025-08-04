import 'package:movie_booking_app/models/movie_info_model.dart';

abstract class MovieDetailsEvent {}

class InitEvent extends MovieDetailsEvent{
  final MovieInfoModel movieInfoModel;
  InitEvent(this.movieInfoModel);
}

class MakePaymentEvent extends MovieDetailsEvent{
  int amount;
  String currency;
  MakePaymentEvent({required this.amount, required this.currency});
}