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
