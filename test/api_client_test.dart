import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'package:reactive/api_client/api_client.dart';
import 'verification_fucntions/verificator.dart';

import 'mocks/api_mocks.dart';
import 'mocks/data_mock.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final limit = 2;
  FirestoreMock store = FirestoreMock();
  ApiClient apiClient = ApiClient(instance: store, limit: limit);

  test('get categories', () async {
    final collectionReference = CollectionReferenceMock();
    final querySnapshot = QuerySnapshotMock();

    when(store.collection('categories')).thenReturn(collectionReference);
    when(collectionReference.getDocuments())
        .thenAnswer((_) => Future.value(querySnapshot));
    when(querySnapshot.documents).thenReturn(categoriesDataMock
        .map((d) => DocumentSnaphsotMock(mockData: d))
        .toList());

    final categories = await apiClient.getCategories();

    for (int i = 0; i < categoriesDataMock.length; i++) {
      expect(
          Verificator.verifyCategory(categories[i], categoriesDataMock[i]), true);
    }
  });

  test('get muscles', () async {
    final collectionReference = CollectionReferenceMock();
    final querySnapshot = QuerySnapshotMock();

    when(store.collection('muscles')).thenReturn(collectionReference);
    when(collectionReference.getDocuments())
        .thenAnswer((_) => Future.value(querySnapshot));
    when(querySnapshot.documents).thenReturn(
        musclesDataMock.map((d) => DocumentSnaphsotMock(mockData: d)).toList());

    final muscles = await apiClient.getMuscles();

    for (int i = 0; i < musclesDataMock.length; i++) {
      expect(Verificator.verifyMuscle(muscles[i], musclesDataMock[i]), true);
    }
  });

  group('get exercises', () {
    final firstPageDocumentSnaphots = firstPageExercisesDataMock
        .map((e) => DocumentSnaphsotMock(mockData: e))
        .toList();
    final secondPageDocumentSnaphots = secondPageExercisesDataMock
        .map((e) => DocumentSnaphsotMock(mockData: e))
        .toList();

    test('get first exercises', () async {
      final collectionReference = CollectionReferenceMock();
      final q1 = QueryMock();
      final q2 = QueryMock();
      final querySnapshot = QuerySnapshotMock();

      when(store.collection('exercises')).thenReturn(collectionReference);
      when(collectionReference.limit(limit)).thenReturn(q1);
      when(q1.orderBy('name', descending: false)).thenReturn(q2);
      when(q2.getDocuments()).thenAnswer((_) => Future.value(querySnapshot));
      when(querySnapshot.documents).thenReturn(firstPageDocumentSnaphots);

      final exercises = await apiClient.getInitialExercises();

      expect(exercises.length, limit);

      for (var i = 0; i < exercises.length; i++) {
        expect(exercises[i], firstPageDocumentSnaphots[i]);
      }
    });

    test('get exercises after snapshot', () async {
      final collectionReference = CollectionReferenceMock();
      final q1 = QueryMock();
      final q2 = QueryMock();
      final q3 = QueryMock();
      final querySnapshot = QuerySnapshotMock();

      when(store.collection('exercises')).thenReturn(collectionReference);
      when(collectionReference.limit(limit)).thenReturn(q1);
      when(q1.orderBy('name', descending: false)).thenReturn(q2);
      when(q2.startAfterDocument(firstPageDocumentSnaphots.last))
          .thenReturn(q3);
      when(q3.getDocuments()).thenAnswer((_) => Future.value(querySnapshot));
      when(querySnapshot.documents).thenReturn(secondPageDocumentSnaphots);

      final exercises = await apiClient.getNextExercises(
          lastSnapshot: firstPageDocumentSnaphots.last);

      expect(exercises.length, 2);

      for (var i = 0; i < exercises.length; i++) {
        expect(exercises[i], secondPageDocumentSnaphots[i]);
      }
    });
  });
}
