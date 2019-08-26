import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/database/database.dart';

class ExerciseManagerBloc
    extends Bloc<ActivityManagerEvent, ExerciseManagerState> {
  @override
  ExerciseManagerState get initialState => ExerciseManagerState([]);

  @override
  Stream<ExerciseManagerState> mapEventToState(
    ActivityManagerEvent event,
  ) async* {
    if (event is FetchActivityManagerActivities) {
      final activities = await DBProvider.db.fetchActivities();
      yield ExerciseManagerState(activities);
    } else if (event is RemoveActivities) {
      await DBProvider.db.deleteActivities(event.activities);
      FetchActivityManagerActivities();
    }
  }
}
