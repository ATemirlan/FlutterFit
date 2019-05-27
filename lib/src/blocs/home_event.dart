abstract class HomeEvent {}

class DayChooseEvent extends HomeEvent {
  final DateTime date;
  final int currentIndex;
  DayChooseEvent(this.date, this.currentIndex);
}

class HomeState {
  final DateTime date;
  final int currentIndex;

  HomeState(this.date, this.currentIndex);
}