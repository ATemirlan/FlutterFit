import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';

class ApiClient {
  static const limit = 15;

  static Future<QuerySnapshot> getExercisesSnapshot() async {
    return await Firestore.instance
        .collection('exercises')
        .orderBy('name', descending: false)
        .limit(limit)
        .getDocuments();
  }

  static Future<QuerySnapshot> getExercisesSnapshotAfter(
      DocumentSnapshot lastSnapshot) async {
    return await Firestore.instance
        .collection('exercises')
        .orderBy('name', descending: false)
        .startAfterDocument(lastSnapshot)
        .limit(limit)
        .getDocuments();
  }

  static Future<QuerySnapshot> getExercisesWithCategory(
      Category category) async {
    return await Firestore.instance
        .collection('exercises')
        .orderBy('name', descending: false)
        .limit(limit)
        .where('category.pk', isEqualTo: category.pk)
        .getDocuments();
  }

  static Future<QuerySnapshot> getExercisesWithCategoryAfterSnapshot(
    Category category,
    DocumentSnapshot lastSnapshot,
  ) async {
    return await Firestore.instance
        .collection('exercises')
        .orderBy('name', descending: false)
        .limit(limit)
        .where('category.pk', isEqualTo: category.pk)
        .startAfterDocument(lastSnapshot)
        .getDocuments();
  }

  static Future<QuerySnapshot> getExercisesWithMuscles(
      List<Muscle> muscles) async {
    final mapMuscles = muscles.map((m) => m.toMap()).toList();

    return await Firestore.instance
        .collection('exercises')
        .orderBy('name', descending: false)
        .limit(limit)
        .where('muscles', arrayContainsAny: mapMuscles)
        .getDocuments();
  }

  static Future<QuerySnapshot> getExercisesWithMusclesAfterSnapshot(
    List<Muscle> muscles,
    DocumentSnapshot lastSnapshot,
  ) async {
    final mapMuscles = muscles.map((m) => m.toMap()).toList();
    return await Firestore.instance
        .collection('exercises')
        .orderBy('name', descending: false)
        .limit(limit)
        .startAfterDocument(lastSnapshot)
        .where('muscles', arrayContainsAny: mapMuscles)
        .getDocuments();
  }

  static Future<List<Category>> getCategories() async {
    final snapshots =
        await Firestore.instance.collection('categories').getDocuments();
    return snapshots.documents
        .map((doc) => Category.fromJSON(doc.data))
        .toList();
  }

  static Future<List<Muscle>> getMuscles() async {
    final snapshots =
        await Firestore.instance.collection('muscles').getDocuments();
    return snapshots.documents.map((doc) => Muscle.fromJSON(doc.data)).toList();
  }
}
