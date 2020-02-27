import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/mockito.dart';
import 'package:reactive/add_workout/bloc/add_workout_barrel.dart';
import 'package:reactive/core/services/api_client.dart';
import 'filter_bloc_test.dart';
import 'test_mocks/api_mocks.dart';
import 'stubs/stubs.dart';

void main() {
  group('add workout bloc', () {
    AddWorkoutBloc addWorkoutBloc;
    ApiClient apiClient;

    List<DocumentSnapshot> docSnapshots;

    setUp(() {
      apiClient = ApiClientMock();
      addWorkoutBloc = AddWorkoutBloc(apiClient: apiClient);
      docSnapshots = [DocumentSnaphsotMock(mockData: exerciseData.first)];
    });

    tearDown(() {
      addWorkoutBloc.close();
    });

    test('initial state', () {
      expect(addWorkoutBloc.state is InitialAddWorkoutState, true);
    });

    blocTest(
      'fetch exercises',
      build: () async {
        when(apiClient.getExercises())
            .thenAnswer((_) => Future.value(docSnapshots));
        return addWorkoutBloc;
      },
      act: (bloc) => bloc.fetchExercises(),
      expect: [
        ExercisesFetched(exercises: [exerciseObjects.first])
      ],
    );

    blocTest(
      'add exercise',
      build: () async => addWorkoutBloc,
      act: (b) => b.addExercise(exerciseObjects[0]),
      expect: [
        SelectedExercisesUpdated([exerciseObjects[0]])
      ],
    );
  });
}
