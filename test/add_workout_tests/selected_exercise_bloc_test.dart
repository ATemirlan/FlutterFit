import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:reactive/scenes/add_exercises/bloc/add_exercises_barrel.dart';

import '../stubs/exercises_stubs.dart';

void main() {
  group('selected exercise bloc', () {
    SelectedExerciseBloc selectedBloc;

    setUp(() {
      selectedBloc = SelectedExerciseBloc();
    });

    tearDown(() {
      selectedBloc.close();
    });

    test('initial state', () {
      expect((selectedBloc.state is SelectedExerciseInitial), true);
    });

    blocTest(
      'add | remove exercises',
      build: () async => selectedBloc,
      act: (b) async {
        await b.addExercise(exerciseObjects[0]);
        await b.addExercise(exerciseObjects[1]);
        await b.removeExercise(exerciseObjects[1]);
      },
      expect: [
        SelectedExercisesUpdated([exerciseObjects[0]]),
        SelectedExercisesUpdated([exerciseObjects[0], exerciseObjects[1]]),
        SelectedExercisesUpdated([exerciseObjects[0]]),
      ],
    );
  });
}
