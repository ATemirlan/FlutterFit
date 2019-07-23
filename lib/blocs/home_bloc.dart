import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:intl/intl.dart';
import 'home_event.dart';
import 'home_state.dart';
import 'package:reactive/supproting/database.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {

  @override
  get initialState {
    return HomeState(
      date: DateTime.now(),
      currentDayIndex: _getDayNumberFrom(DateTime.now()),
      trainings: [],
    );
  }

  @override
  Stream<HomeState> mapEventToState(HomeEvent event) async* {
    if (event is DayChooseEvent) {
      event.controller.jumpToPage(_getDayNumberFrom(event.date));
      yield currentState.copyWith(
        date: event.date,
        currentDayIndex: _getDayNumberFrom(event.date),
      );
    } else if (event is DayPageViewChanged) {
      final diff = event.index - currentState.currentDayIndex;
      final newDate = currentState.date.add(Duration(days: diff));

      yield currentState.copyWith(
        date: newDate,
        currentDayIndex: event.index,
      );
    } else if (event is FetchTrainingsEvent) {
      final trainings = await DBProvider.db.fetchTrainings();
      yield currentState.copyWith(trainings: trainings);
    }
  }

  int _getDayNumberFrom(DateTime date) {
    final startOfYear = DateTime(date.year, 1, 1);
    return date.difference(startOfYear).inDays;
  }

  int _getWeekNumberFrom(DateTime date) {
    int dayOfYear = int.parse(DateFormat("D").format(date));
    return ((dayOfYear - date.weekday + 10) / 7).floor();
  }
}
