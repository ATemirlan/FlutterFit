import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/database.dart';

class TrainingSessionBloc
    extends Bloc<TrainingSessionEvent, TrainingSessionState> {
  @override
  TrainingSessionState get initialState => TrainingSessionState(trainings: []);

  @override
  Stream<TrainingSessionState> mapEventToState(
    TrainingSessionEvent event,
  ) async* {
    if (event is FetchTrainingsFromDatabase) {
      final trainings = await DBProvider.db.fetchTrainingTemplates();
      yield TrainingSessionState(trainings: trainings);
    } else if (event is CreateNewTrainingEvent) {
      final trainings = currentState.trainings;
      trainings.add(event.training);
      yield TrainingSessionState(trainings: trainings);
    } else if (event is DeleteTrainingEvent) {
      await DBProvider.db.deleteTrainingTemplate(event.training);
      dispatch(FetchTrainingsFromDatabase());
    } else if (event is UpdateTrainingEvent) {
      await DBProvider.db.updateTrainingTemplate(event.training);
      dispatch(FetchTrainingsFromDatabase());
    } else if (event is SaveTrainingSessionEvent) {
      DBProvider.db.addTrainingTemplate(event.training);
      dispatch(FetchTrainingsFromDatabase());
    }
  }
}
