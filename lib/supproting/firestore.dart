
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';

//addMuscles() {
//  final muscles =
//  musclesArray.map((muscle) => Muscle.fromJSON(muscle)).toList();
//
//  for (final muscle in muscles) {
//    Firestore.instance
//        .collection('muscles')
//        .document('${muscle.pk}')
//        .setData(muscle.toMap());
//  }
//}
//
//addCategories() {
//  final categories =
//  categoryArray.map((category) => Category.fromJSON(category)).toList();
//
//  for (final category in categories) {
//    Firestore.instance
//        .collection('categories')
//        .document('${category.pk}')
//        .setData(category.toMap());
//  }
//}
//
//addExercises() {
//  for (final exercise in exercisesArray) {
//    if (exercise['fields']['language'] == 2) {
//      final id = exercise['fields']['category'];
//      final musclesIds = exercise['fields']['muscles'];
//
//      List<Muscle> muscles = [];
//
//      for (final mid in musclesIds) {
//        if (mid is int) muscles.add(_getMuscle(mid));
//      }
//
//      final e = Exercise.fromJSON(exercise, _getCategory(id), muscles);
//
//      Firestore.instance
//          .collection('exercises')
//          .document('${e.pk}')
//          .setData(e.toMap());
//    }
//  }
//}
//
//Category _getCategory(int id) {
//  final categories =
//  categoryArray.map((category) => Category.fromJSON(category)).toList();
//  return categories.firstWhere((category) => category.pk == id);
//}
//
//Muscle _getMuscle(int id) {
//  final muscles =
//  musclesArray.map((muscle) => Muscle.fromJSON(muscle)).toList();
//  return muscles.firstWhere((muscle) => muscle.pk == id);
//}
//
//final categoryArray = [
//  {
//    "pk": 8,
//    "fields": {"name": "Arms"},
//    "model": "exercises.exercisecategory"
//  },
//  {
//    "pk": 9,
//    "fields": {"name": "Legs"},
//    "model": "exercises.exercisecategory"
//  },
//  {
//    "pk": 10,
//    "fields": {"name": "Abs"},
//    "model": "exercises.exercisecategory"
//  },
//  {
//    "pk": 11,
//    "fields": {"name": "Chest"},
//    "model": "exercises.exercisecategory"
//  },
//  {
//    "pk": 12,
//    "fields": {"name": "Back"},
//    "model": "exercises.exercisecategory"
//  },
//  {
//    "pk": 13,
//    "fields": {"name": "Shoulders"},
//    "model": "exercises.exercisecategory"
//  },
//  {
//    "pk": 14,
//    "fields": {"name": "Calves"},
//    "model": "exercises.exercisecategory"
//  }
//];
//
//final musclesArray = [
//  {
//    "pk": 2,
//    "model": "exercises.muscle",
//    "fields": {"is_front": true, "name": "Anterior deltoid"}
//  },
//  {
//    "pk": 1,
//    "model": "exercises.muscle",
//    "fields": {"is_front": true, "name": "Biceps brachii"}
//  },
//  {
//    "pk": 11,
//    "model": "exercises.muscle",
//    "fields": {"is_front": false, "name": "Biceps femoris"}
//  },
//  {
//    "pk": 13,
//    "model": "exercises.muscle",
//    "fields": {"is_front": true, "name": "Brachialis"}
//  },
//  {
//    "pk": 16,
//    "model": "exercises.muscle",
//    "fields": {"is_front": false, "name": "Erector spinae"}
//  },
//  {
//    "pk": 7,
//    "model": "exercises.muscle",
//    "fields": {"is_front": false, "name": "Gastrocnemius"}
//  },
//  {
//    "pk": 8,
//    "model": "exercises.muscle",
//    "fields": {"is_front": false, "name": "Gluteus maximus"}
//  },
//  {
//    "pk": 12,
//    "model": "exercises.muscle",
//    "fields": {"is_front": false, "name": "Latissimus dorsi"}
//  },
//  {
//    "pk": 14,
//    "model": "exercises.muscle",
//    "fields": {"is_front": true, "name": "Obliquus externus abdominis"}
//  },
//  {
//    "pk": 4,
//    "model": "exercises.muscle",
//    "fields": {"is_front": true, "name": "Pectoralis major"}
//  },
//  {
//    "pk": 10,
//    "model": "exercises.muscle",
//    "fields": {"is_front": true, "name": "Quadriceps femoris"}
//  },
//  {
//    "pk": 6,
//    "model": "exercises.muscle",
//    "fields": {"is_front": true, "name": "Rectus abdominis"}
//  },
//  {
//    "pk": 3,
//    "model": "exercises.muscle",
//    "fields": {"is_front": true, "name": "Serratus anterior"}
//  },
//  {
//    "pk": 15,
//    "model": "exercises.muscle",
//    "fields": {"is_front": false, "name": "Soleus"}
//  },
//  {
//    "pk": 9,
//    "model": "exercises.muscle",
//    "fields": {"is_front": false, "name": "Trapezius"}
//  },
//  {
//    "pk": 5,
//    "model": "exercises.muscle",
//    "fields": {"is_front": false, "name": "Triceps brachii"}
//  }
//];