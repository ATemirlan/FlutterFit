import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reactive/core/model/model.dart';

class ApiClient {
  final Firestore instance;
  final int limit;

  ApiClient({
    Firestore instance,
    this.limit = 20,
  }) : instance = instance ?? Firestore.instance;

  Future<List<Category>> getCategories() async {
    final collectionReference = instance.collection('categories');
    final querySnapshot = await collectionReference.getDocuments();
    final categories = querySnapshot.documents
        .map((doc) => Category.fromJSON(doc.data))
        .toList();
    return categories;
  }

  Future<List<Muscle>> getMuscles() async {
    final collectionReference = instance.collection('muscles');
    final querySnapshot = await collectionReference.getDocuments();
    final muscles = querySnapshot.documents
        .map((doc) => Muscle.fromJSON(doc.data))
        .toList();
    return muscles;
  }

  Future<List<DocumentSnapshot>> getExercises({
    Category category,
    List<Muscle> muscles,
  }) async {
    final collectionReference = instance.collection('exercises');
    final query =
        collectionReference.limit(limit).orderBy('name', descending: false);
    final docs = await query.getDocuments();
    return docs.documents;
  }

  Future<List<DocumentSnapshot>> getNextExercises({
    DocumentSnapshot lastSnapshot,
  }) async {
    final collectionReference = instance.collection('exercises');
    final query = collectionReference
        .limit(limit)
        .orderBy('name', descending: false)
        .startAfterDocument(lastSnapshot);
    final docs = await query.getDocuments();
    return docs.documents;
  }

  Future<List<DocumentSnapshot>> getExercisesWithCategory({
    Category category,
  }) async {
    final collectionReference = instance.collection('exercises');
    final query = collectionReference
        .limit(limit)
        .orderBy('name', descending: false)
        .where('category.pk', isEqualTo: category.pk);
    final docs = await query.getDocuments();
    return docs.documents;
  }

  Future<List<DocumentSnapshot>> getNextExercisesWithCategory({
    Category category,
    DocumentSnapshot lastSnapshot,
  }) async {
    final collectionReference = instance.collection('exercises');
    final query = collectionReference
        .limit(limit)
        .orderBy('name', descending: false)
        .where('category.pk', isEqualTo: category.pk)
        .startAfterDocument(lastSnapshot);
    final docs = await query.getDocuments();
    return docs.documents;
  }

  Future<List<DocumentSnapshot>> getExercisesWithMuscles({
    List<Muscle> muscles,
  }) async {
    final mapMuscles = muscles.map((m) => m.toMap()).toList();
    final collectionReference = instance.collection('exercises');
    final query = collectionReference
        .limit(limit)
        .orderBy('name', descending: false)
        .where('muscles', arrayContainsAny: mapMuscles);
    final docs = await query.getDocuments();
    return docs.documents;
  }

  Future<List<DocumentSnapshot>> getNextExercisesWithMuscles({
    List<Muscle> muscles,
    DocumentSnapshot lastSnapshot,
  }) async {
    final mapMuscles = muscles.map((m) => m.toMap()).toList();
    final collectionReference = instance.collection('exercises');
    final query = collectionReference
        .limit(limit)
        .orderBy('name', descending: false)
        .where('muscles', arrayContainsAny: mapMuscles)
        .startAfterDocument(lastSnapshot);
    final docs = await query.getDocuments();
    return docs.documents;
  }
}
