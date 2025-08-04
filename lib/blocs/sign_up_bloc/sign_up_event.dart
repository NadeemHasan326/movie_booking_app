import 'package:flutter/material.dart';

abstract class SignUpEvent {}

class InitEvent extends SignUpEvent {}

class SignUpButtonEvent extends SignUpEvent {
  final BuildContext context;
  SignUpButtonEvent({required this.context});
}
