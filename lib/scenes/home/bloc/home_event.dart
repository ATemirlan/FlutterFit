import 'package:flutter/material.dart';
import 'package:reactive/core/model/model.dart';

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

class SaveWorkout extends HomeEvent {
  final Workout workout;
  SaveWorkout(this.workout);
}

class FetchWorkouts extends HomeEvent {}
