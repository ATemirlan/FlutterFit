import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';

class Exercise {
  final int pk;
  final String name;
  final String description;
  final Category category;
  final List<Muscle> muscles;

  Exercise({
    this.pk,
    this.name,
    this.description,
    this.category,
    this.muscles,
  });

  factory Exercise.fromExerciseJSON(Map<String, dynamic> json) {
//    final musclesJson = List<Map<String, String>>.from(json['muscles']);// json['muscles'];
    List<Muscle> muscles = [];

    final List<Map<String, dynamic>> list = json['muscles'];

    for (final l in list) {
      print(l);
    }
//    final List<Map<String, dynamic>> musclesJson = json['muscles'];

//    for (json in musclesJson) {
//      muscles.add(Muscle.fromMuscleJSON(json));
//    }

//    final muscles = musclesJson.map((json) {
//      print(json);
//      final muscle = Muscle.fromMuscleJSON(json);
//      return muscle;
//    }).toList();

    return Exercise(
      pk: json['pk'],
      name: json['name'],
      description: json['description'],
      category: Category.fromCategoryJSON(json['category']),
      muscles: muscles,
    );
  }

  Map<String, dynamic> toMap() {
    final ms = muscles.map((muscle) => muscle.toMap()).toList();

    return {
      'pk': pk,
      'name': name,
      'description': description,
      'category': category.toMap(),
      'muscles': ms,
    };
  }
}
