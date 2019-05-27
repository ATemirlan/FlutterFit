import 'dart:async';
import 'package:bloc/bloc.dart';
import 'home_event.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  @override
  get initialState => HomeState(DateTime.now(), getCurrentDay());

  @override
  Stream<HomeState> mapEventToState(HomeEvent event) async* {
    yield HomeState((event as DayChooseEvent).date, (event as DayChooseEvent).currentIndex);
  }

  int getCurrentDay() {
    final date = DateTime.now();
    final startOfYear = DateTime(date.year, 1, 1);
    return date.difference(startOfYear).inDays;
  }
}

