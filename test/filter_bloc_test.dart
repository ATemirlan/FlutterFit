import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:reactive/api_client/api_client.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';
import 'mocks/data_mock.dart';

class FilterBlockMock extends Mock implements FilterBloc {
  @override
  List<Muscle> selectedMuscles;

  @override
  Category selectedCategory;

  FilterBlockMock({this.selectedMuscles, this.selectedCategory});
}

class ApiClientMock extends Mock implements ApiClient {}

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  group('filter bloc', () {
    FilterBloc filterBloc;
    ApiClient apiClient;

    setUp(() {
      apiClient = ApiClientMock();
      filterBloc = FilterBloc(apiClient: apiClient);
    });

    test('initial state', () {
      expect(filterBloc.initialState is InitialFilterState, true);
    });

    blocTest(
      'emits categories',
      build: () {
        when(apiClient.getCategories())
            .thenAnswer((_) => Future.value([]));
        return filterBloc;
      },
      act: (b) async => await b.fetchCategories(),
      expect: [
        isA<InitialFilterState>(),
        isA<FilterCategoriesFetchedState>(),
      ],
    );

    blocTest(
      'emits muscles',
      build: () {
        when(apiClient.getMuscles())
            .thenAnswer((_) => Future.value([]));
        return filterBloc;
      },
      act: (bloc) async => await bloc.fetchMuscles(),
      expect: [
        isA<InitialFilterState>(),
        isA<FilterMusclesFetchedState>(),
      ],
    );

    blocTest(
      'emits state from muscle selection',
      build: () => filterBloc,
      act: (bloc) async => await bloc.selectMuscle(musclesMock.last),
      expect: [
        isA<InitialFilterState>(),
        isA<FilterMuscleSelectedState>(),
      ],
    );

    blocTest(
      'emits state from category selection',
      build: () => filterBloc,
      act: (bloc) async => await bloc.selectCategory(categoriesMock.first),
      expect: [
        isA<InitialFilterState>(),
        isA<FilterCategorySelectedState>(),
      ],
    );
  });

  group('bloc functions', () {
    test('update muscles', () {
      //ignore: close_sinks
      final bloc = FilterBloc(
        selectedMuscles: [musclesMock[0], musclesMock[1]],
        selectedCategory: categoriesMock.first,
      );

      bloc.updateMuscles(musclesMock.last);
      expect(bloc.selectedMuscles.length, 3);
      expect(bloc.selectedCategory, null);

      bloc.updateMuscles(musclesMock.last);
      expect(bloc.selectedMuscles.length, 2);
      expect(bloc.selectedCategory, null);

      bloc.updateMuscles(musclesMock.first);
      bloc.updateMuscles(musclesMock[1]);
      expect(bloc.selectedMuscles.length, 0);
      expect(bloc.selectedCategory, null);
    });

    test('update category', () {
      //ignore: close_sinks
      final bloc = FilterBloc(
        selectedMuscles: [musclesMock[0], musclesMock[1]],
        selectedCategory: categoriesMock.first,
      );

      bloc.updateCategory(categoriesMock.first);
      expect(bloc.selectedCategory, categoriesMock.first);
      expect(bloc.selectedMuscles, []);
    });
  });
}
