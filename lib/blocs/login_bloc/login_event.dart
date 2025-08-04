import 'package:flutter/material.dart';

abstract class LoginEvent {}

class InitEvent extends LoginEvent{}

class LoginButtonClick extends LoginEvent{
  final BuildContext context;
  LoginButtonClick({required this.context});
}