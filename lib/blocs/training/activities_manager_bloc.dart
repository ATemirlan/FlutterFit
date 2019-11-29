import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:reactive/blocs/bloc.dart';

class ActivitiesManagerBloc
    extends Bloc<ActivityManagerEvent, ActivityManagerState> {
  @override
  ActivityManagerState get initialState => ActivityManagerState([]);

  @override
  Stream<ActivityManagerState> mapEventToState(
    ActivityManagerEvent event,
  ) async* {
    if (event is FetchActivityManagerActivities) {
      yield ActivityManagerState([]);
    } else if (event is AddNewActivity) {
      dispatch(FetchActivityManagerActivities());
    } else if (event is UpdateActivity) {
      dispatch(FetchActivityManagerActivities());
    } else if (event is RemoveActivityFromDatabase) {
      dispatch(FetchActivityManagerActivities());
    }
  }
}
