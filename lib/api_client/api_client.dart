import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';

class ApiClient {
  static Future<QuerySnapshot> getExercises(
      DocumentSnapshot lastSnapshot) async {
    final limit = 10;

    final docs = lastSnapshot == null
        ? await Firestore.instance
            .collection('exercises')
            .orderBy('name', descending: false)
            .limit(limit)
            .getDocuments()
        : await Firestore.instance
            .collection('exercises')
            .orderBy('name', descending: false)
            .startAfterDocument(lastSnapshot)
            .limit(limit)
            .getDocuments();

    return docs;
  }

  static Future<List<Category>> getCategories() async {
    final snapshots = await Firestore.instance.collection('categories').getDocuments();
    return snapshots.documents.map((doc) => Category.fromJSON(doc.data)).toList();
  }

  static Future<List<Muscle>> getMuscles() async {
    final snapshots = await Firestore.instance.collection('muscles').getDocuments();
    return snapshots.documents.map((doc) => Muscle.fromJSON(doc.data)).toList();
  }

}
