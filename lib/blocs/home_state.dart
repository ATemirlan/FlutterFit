import 'package:reactive/model/model.dart';

class HomeState {
  final DateTime date;
  final int currentDayIndex;
  final List<Training> trainings;

  HomeState({this.date, this.currentDayIndex, this.trainings});

  HomeState copyWith(
      {DateTime date, int currentDayIndex, List<Training> trainings}) {
    return HomeState(
      date: date ?? this.date,
      currentDayIndex: currentDayIndex ?? this.currentDayIndex,
      trainings: trainings ?? this.trainings,
    );
  }
}
