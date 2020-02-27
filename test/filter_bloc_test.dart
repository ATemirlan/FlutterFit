import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:reactive/core/services/api_client.dart';
import 'package:reactive/filter/bloc/filter_barrel.dart';

import 'stubs/stubs.dart';

class ApiClientMock extends Mock implements ApiClient {}

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  group('filter bloc', () {
    FilterBloc filterBloc;
    ApiClient apiClient;

    setUp(() {
      apiClient = ApiClientMock();
      filterBloc = FilterBloc(
        apiClient: apiClient,
      );
    });

    tearDown(() {
      filterBloc.close();
    });

    test('initial state', () {
      expect(filterBloc.initialState is FilterInitialState, true);
    });

    blocTest(
      'emits categories',
      build: () async {
        when(apiClient.getCategories()).thenAnswer((_) => Future.value([]));
        return filterBloc;
      },
      act: (b) => b.fetchCategories(),
      expect: [CategoriesFetched([])],
    );

    blocTest(
      'emits muscles',
      build: () async {
        when(apiClient.getMuscles()).thenAnswer((_) => Future.value([]));
        return filterBloc;
      },
      act: (bloc) => bloc.fetchMuscles(),
      expect: [MusclesFetched([])],
    );

    blocTest(
      'emits state from muscle or category selection',
      build: () async => filterBloc,
      act: (bloc) async {
        await bloc.selectMuscle(muscleObjects.last);
        await bloc.selectMuscle(muscleObjects.first);
        await bloc.selectCategory(categoryObjects.first);
        await bloc.selectCategory(categoryObjects.last);
        await bloc.selectCategory(categoryObjects.last);
        await bloc.selectMuscle(muscleObjects.last);
      },
      expect: [
        FilterChanged(muscles: [muscleObjects.last]),
        FilterChanged(muscles: [muscleObjects.last, muscleObjects.first]),
        FilterChanged(muscles: [], category: categoryObjects.first),
        FilterChanged(muscles: [], category: categoryObjects.last),
        FilterChanged(muscles: [muscleObjects.last]),
      ],
    );
  });
}
