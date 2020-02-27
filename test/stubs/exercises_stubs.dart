import 'package:reactive/core/model/model.dart';
import 'categories_stubs.dart';
import 'muscles_stubs.dart';

final exerciseObjects = [
  Exercise(
    pk: 1,
    name: 'Ex1',
    description: 'Des1',
    category: categoryObjects[0],
    muscles: [muscleObjects[0], muscleObjects[1]],
  ),
  Exercise(
    pk: 2,
    name: 'Ex2',
    description: 'Des2',
    category: categoryObjects[1],
    muscles: [],
  ),
  Exercise(
    pk: 3,
    name: 'Ex3',
    description: 'Des3',
    category: categoryObjects[2],
    muscles: [muscleObjects[2]],
  ),
  Exercise(
    pk: 4,
    name: 'Ex4',
    category: categoryObjects[3],
    muscles: [muscleObjects[2]],
  ),
];

final exerciseData = [
  Map<String, dynamic>.from({
    'pk': 1,
    'name': 'Ex1',
    'description': 'Des1',
    'category': categoryData[0],
    'muscles': [muscleData[0], muscleData[1]],
  }),
  Map<String, dynamic>.from({
    'pk': 2,
    'name': 'Ex2',
    'description': 'Des2',
    'category': categoryData[1],
    'muscles': [],
  }),
  Map<String, dynamic>.from({
    'pk': 3,
    'name': 'Ex3',
    'description': 'Des3',
    'category': categoryData[2],
    'muscles': [muscleData[2]],
  }),
  Map<String, dynamic>.from({
    'pk': 4,
    'name': 'Ex4',
    'category': categoryData[3],
    'muscles': [muscleData[2]],
  }),
];
