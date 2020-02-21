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

  factory Exercise.fromJSON(Map<String, dynamic> json) {
    final musclesJson = json['muscles'] as List;
    final muscles = musclesJson.map((json) => Muscle.fromJSON(json)).toList();

    return Exercise(
      pk: json['pk'],
      name: json['name'],
      description: json['description'],
      category: Category.fromJSON(json['category']),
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

  @override
  String toString() {
    return '$pk $name';
  }
}
