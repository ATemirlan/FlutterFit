import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/database/database.dart';

class ActivitiesManagerBloc
    extends Bloc<ActivityManagerEvent, ActivityManagerState> {
  @override
  ActivityManagerState get initialState => ActivityManagerState([]);

  @override
  Stream<ActivityManagerState> mapEventToState(
    ActivityManagerEvent event,
  ) async* {
    if (event is FetchActivityManagerActivities) {
      final activities = await DBProvider.db.fetchActivities();
      yield ActivityManagerState(activities);
    } else if (event is AddNewActivity) {
      await DBProvider.db.addActivity(event.newActivity);
      dispatch(FetchActivityManagerActivities());
    } else if (event is UpdateActivity) {
      await DBProvider.db.updateActivity(event.activity);
      dispatch(FetchActivityManagerActivities());
    } else if (event is RemoveActivityFromDatabase) {
      await DBProvider.db.deleteActivity(event.activity);
      dispatch(FetchActivityManagerActivities());
    }
  }
}
