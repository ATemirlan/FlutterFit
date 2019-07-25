import 'package:flutter/material.dart';

abstract class HomeEvent {}

class DayChooseEvent extends HomeEvent {
  final DateTime date;
  final PageController controller;
  DayChooseEvent(this.date, this.controller);
}

class DayPageViewChanged extends HomeEvent {
  final int index;
  DayPageViewChanged(this.index);
}

class FetchTrainingsEvent extends HomeEvent {}
