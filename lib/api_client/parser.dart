import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/exercise.dart';
import 'package:reactive/model/muscle.dart';

class Parser {



  static Exercise parseExercise(DocumentSnapshot document) {
    return Exercise(
      pk: document.data['pk'],
      name: document.data['name'],
      description: document.data['description'],
      category: _getCategory(document.data),
      muscles: _getMuscles(document.data),
    );
  }

  static Category _getCategory(Map<String, dynamic> data) {
    return Category(
      pk: data['category']['pk'],
      name: data['category']['name'],
    );
  }

  static List<Muscle> _getMuscles(Map<String, dynamic> data) {
    final musclesJson = data['muscles'] as List;
    return musclesJson
        .map((m) => Muscle(name: m['name'], pk: m['pk']))
        .toList();
  }

}