import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_booking_app/blocs/profile_bloc/profile_event.dart';
import 'package:movie_booking_app/blocs/profile_bloc/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(InitState()) {
    on<InitEvent>((emit, event) {
      log("event from profile bloc");
    });
  }
}
