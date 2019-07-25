import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/database.dart';

class TrainingSessionBloc
    extends Bloc<TrainingSessionEvent, TrainingSessionState> {

  @override
  TrainingSessionState get initialState =>
      TrainingSessionState(trainings: []);

  @override
  Stream<TrainingSessionState> mapEventToState(
    TrainingSessionEvent event,
  ) async* {
    if (event is FetchTrainingsFromDatabase) {
      final trainings = await DBProvider.db.fetchTrainings();
      yield TrainingSessionState(trainings: trainings);
    } else if (event is CreateNewTrainingEvent) {
      final trainings = currentState.trainings;
      trainings.add(event.training);
      yield TrainingSessionState(trainings: trainings);
    } else if (event is DeleteTrainingEvent) {
      final trainings = currentState.trainings;
      trainings.remove(event.training);
      yield TrainingSessionState(trainings: trainings);
    } else if (event is ChangeTrainingEvent) {
      final trainings = currentState.trainings;
      final index = trainings.indexOf(event.training);
      trainings.removeAt(index);
      trainings.insert(index, event.changedTraining);
      yield TrainingSessionState(trainings: trainings);
    } else if (event is SaveTrainingSessionEvent) {
      DBProvider.db.addTraining(event.training);
      dispatch(FetchTrainingsFromDatabase());
    }
  }
}
