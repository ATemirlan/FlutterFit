import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/mockito.dart';
import 'package:reactive/scenes/add_exercises/bloc/add_exercises_barrel.dart';
import 'package:reactive/core/services/api_client.dart';

import '../stubs/stubs.dart';
import '../test_mocks/api_mocks.dart';

void main() {
  group('add workout bloc', () {
    LibExercisesBloc libBloc;
    ApiClient apiClient;

    List<DocumentSnapshot> initialDocSnapshots;
    List<DocumentSnapshot> nextDocSnapshots;

    setUp(() {
      apiClient = ApiClientMock();
      libBloc = LibExercisesBloc(apiClient: apiClient);
      initialDocSnapshots = [DocumentSnaphsotMock(mockData: exerciseData[0])];
      nextDocSnapshots = [DocumentSnaphsotMock(mockData: exerciseData[1])];
    });

    tearDown(() {
      libBloc.close();
    });

    test('initial state', () {
      expect(libBloc.state is InitialAddWorkoutState, true);
    });

    blocTest(
      'fetch exercises',
      build: () async {
        when(apiClient.getExercises())
            .thenAnswer((_) => Future.value(initialDocSnapshots));
        return libBloc;
      },
      act: (bloc) => bloc.fetchExercises(),
      expect: [
        ExercisesFetched(exercises: [exerciseObjects.first])
      ],
    );

    blocTest(
      'fetch next exercises',
      build: () async {
        when(apiClient.getExercises())
            .thenAnswer((_) => Future.value(initialDocSnapshots));
        when(apiClient.getNextExercises(lastSnapshot: initialDocSnapshots.last))
            .thenAnswer((_) => Future.value(nextDocSnapshots));
        return libBloc;
      },
      act: (bloc) async {
        await bloc.fetchExercises();
        await bloc.fetchNextExercises();
      },
      expect: [
        ExercisesFetched(exercises: [exerciseObjects[0]]),
        ExercisesFetched(exercises: [exerciseObjects[0], exerciseObjects[1]]),
      ],
    );
  });
}
