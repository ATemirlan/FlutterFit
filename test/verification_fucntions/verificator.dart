import 'package:reactive/model/category.dart';
import 'package:reactive/model/exercise.dart';
import 'package:reactive/model/muscle.dart';

class Verificator {
  static bool verifyMuscle(Muscle muscle, Map<String, dynamic> data) {
    return muscle.pk == data['pk'] && muscle.name == data['name'];
  }

  static bool verifyCategory(Category category, Map<String, dynamic> data) {
    return category.pk == data['pk'] && category.name == data['name'];
  }

  static bool verifyExercise(Exercise exercise, Map<String, dynamic> data) {
    bool isMusclesVerified = true;

    for (var i = 0; i < exercise.muscles.length - 1; i++) {
      if (!verifyMuscle(exercise.muscles[i], data['muscles'][i])) {
        isMusclesVerified = false;
      }
    }

    return isMusclesVerified &&
        exercise.pk == data['pk'] &&
        exercise.name == data['name'] &&
        exercise.description == data['description'] &&
        verifyCategory(exercise.category, data['category']);
  }
}
