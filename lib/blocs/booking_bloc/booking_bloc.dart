import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_booking_app/blocs/booking_bloc/booking_event.dart';
import 'package:movie_booking_app/blocs/booking_bloc/booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  BookingBloc() : super(InitState()) {
    on<InitEvent>((event, emit) {
      log("Init event from Booking bloc");
    });
  }
}
