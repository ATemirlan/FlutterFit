import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/exercise.dart';
import 'package:reactive/model/muscle.dart';

class ApiClient {
  static const limit = 15;

  // static Future<QuerySnapshot> getExercises({
  //   Category category,
  //   List<Muscle> muscles,
  //   DocumentSnapshot lastSnapshot,
  // }) async {
  //   if (category != null) {
  //     return _getLastExerciseWithCategorySnapshot(category, lastSnapshot);
  //   }

  //   if (muscles != null && muscles.length > 0) {
  //     return _getLastExerciseWithMusclesSnapshot(muscles, lastSnapshot);
  //   }

  //   return _getLastExerciseSnapshot(lastSnapshot);
  // }

  static Future<QuerySnapshot> getLastExerciseSnapshot(
      DocumentSnapshot lastSnapshot) async {
    final docs = lastSnapshot == null
        ? _getExerciseSnapshot()
        : _getExerciseSnapshotAfter(lastSnapshot);
    return docs;
  }

  static Future<QuerySnapshot> getLastExerciseWithCategorySnapshot(
      Category category, DocumentSnapshot lastSnapshot) async {
    final docs = lastSnapshot == null
        ? _getExerciseWithCategory(category)
        : _getExerciseWithCategoryAfterSnapshot(category, lastSnapshot);
    return docs;
  }

  static Future<QuerySnapshot> getLastExerciseWithMusclesSnapshot(
      List<Muscle> muscles, DocumentSnapshot lastSnapshot) async {
    final docs = lastSnapshot == null
        ? await _getExerciseWithMuscles(muscles)
        : await _getExerciseWithMusclesAfterSnapshot(muscles, lastSnapshot);
    return docs;
  }

  static Future<QuerySnapshot> _getExerciseSnapshot() async {
    return await Firestore.instance
        .collection('exercises')
        .orderBy('name', descending: false)
        .limit(limit)
        .getDocuments();
  }

  static Future<QuerySnapshot> _getExerciseSnapshotAfter(
      DocumentSnapshot lastSnapshot) async {
    return await Firestore.instance
        .collection('exercises')
        .orderBy('name', descending: false)
        .startAfterDocument(lastSnapshot)
        .limit(limit)
        .getDocuments();
  }

  static Future<QuerySnapshot> _getExerciseWithCategory(
      Category category) async {
    return await Firestore.instance
        .collection('exercises')
        .orderBy('name', descending: false)
        .limit(limit)
        .where('category.pk', isEqualTo: category.pk)
        .getDocuments();
  }

  static Future<QuerySnapshot> _getExerciseWithCategoryAfterSnapshot(
      Category category, DocumentSnapshot lastSnapshot) async {
    return await Firestore.instance
        .collection('exercises')
        .orderBy('name', descending: false)
        .limit(limit)
        .where('category.pk', isEqualTo: category.pk)
        .startAfterDocument(lastSnapshot)
        .getDocuments();
  }

  static Future<QuerySnapshot> _getExerciseWithMuscles(
      List<Muscle> muscles) async {
    final mapMuscles = muscles.map((m) => m.toMap()).toList();
    print('1');

    return await Firestore.instance
        .collection('exercises')
        .orderBy('name', descending: false)
        .limit(limit)
        .where('muscles', arrayContains: mapMuscles)
        .getDocuments();
  }

  static Future<QuerySnapshot> _getExerciseWithMusclesAfterSnapshot(
      List<Muscle> muscles, DocumentSnapshot lastSnapshot) async {
    final mapMuscles = muscles.map((m) => m.toMap()).toList();
    final ref = Firestore.instance
        .collection('exercises')
        .orderBy('name', descending: false)
        .limit(limit)
        .startAfterDocument(lastSnapshot);

    final d = ref.where('muscles', arrayContains: [{'pk': 15, 'name': 'Soleus'}][0]);
    
    // mapMuscles.forEach((m) {
    //   d = ref.where('muscles', arrayContains: m);
    // });

    final docs = await d.getDocuments();
    print(docs.documents);
    return docs;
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
