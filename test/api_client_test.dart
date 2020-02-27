import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:reactive/core/services/api_client.dart';

import 'verification_fucntions/verificator.dart';

import 'test_mocks/api_mocks.dart';
import 'stubs/stubs.dart';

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
    when(querySnapshot.documents).thenReturn(
        categoryData.map((d) => DocumentSnaphsotMock(mockData: d)).toList());

    final categories = await apiClient.getCategories();

    for (int i = 0; i < categoryData.length; i++) {
      expect(Verificator.verifyCategory(categories[i], categoryData[i]),
          true);
    }
  });

  test('get muscles', () async {
    final collectionReference = CollectionReferenceMock();
    final querySnapshot = QuerySnapshotMock();

    when(store.collection('muscles')).thenReturn(collectionReference);
    when(collectionReference.getDocuments())
        .thenAnswer((_) => Future.value(querySnapshot));
    when(querySnapshot.documents).thenReturn(
        muscleData.map((d) => DocumentSnaphsotMock(mockData: d)).toList());

    final muscles = await apiClient.getMuscles();

    for (int i = 0; i < muscleData.length; i++) {
      expect(Verificator.verifyMuscle(muscles[i], muscleData[i]), true);
    }
  });

  group('get exercises', () {
    final firstPageDocumentSnaphots = [exerciseData[0], exerciseData[1]]
        .map((e) => DocumentSnaphsotMock(mockData: e))
        .toList();
    final secondPageDocumentSnaphots = [exerciseData[2], exerciseData[3]]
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

      final exercises = await apiClient.getExercises();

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
