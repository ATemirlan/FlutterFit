import 'package:reactive/core/model/model.dart';

class HomeState {
  final DateTime date;
  final List<Workout> workouts;

  HomeState({this.date, this.workouts});

  HomeState copyWith(
      {DateTime date, int currentDayIndex, List<Workout> workouts}) {
    return HomeState(
      date: date ?? this.date,
      workouts: workouts ?? this.workouts,
    );
  }
}
