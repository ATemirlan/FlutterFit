import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';

final musclesDataMock = [
  Map<String, dynamic>.from({
    'pk': 1,
    'name': 'Biceps brachii',
  }),
  Map<String, dynamic>.from({
    'pk': 2,
    'name': 'Triceps femories',
  }),
  Map<String, dynamic>.from({
    'pk': 3,
    'name': 'Biceps femories',
  }),
  Map<String, dynamic>.from({
    'pk': 4,
    'name': 'Pectoralis major',
  }),
];

final categoriesDataMock = [
  Map<String, dynamic>.from({
    'pk': 1,
    'name': 'Abs',
  }),
  Map<String, dynamic>.from({
    'pk': 2,
    'name': 'Chest',
  }),
  Map<String, dynamic>.from({
    'pk': 3,
    'name': 'Arms',
  }),
  Map<String, dynamic>.from({
    'pk': 4,
    'name': 'Legs',
  }),
];

final firstPageExercisesDataMock = [
  Map<String, dynamic>.from({
    'pk': 1,
    'name': 'Decline bench press barell',
    'decription':
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
    'category': {
      'pk': 2,
      'name': 'Chest',
    },
    'muscles': [
      {
        'pk': 4,
        'name': 'Pectoralis major',
      },
    ]
  }),
  Map<String, dynamic>.from({
    'pk': 2,
    'name': 'Decline bench press dumpbell',
    'decription':
        'Dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
    'category': {
      'pk': 2,
      'name': 'Chest',
    },
    'muscles': [
      {
        'pk': 4,
        'name': 'Pectoralis major',
      },
      {
        'pk': 3,
        'name': 'Biceps femories',
      },
    ]
  }),
];

final secondPageExercisesDataMock = [
  Map<String, dynamic>.from({
    'pk': 3,
    'name': 'Standing calf raises 2',
    'decription': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. 1',
    'category': {
      'pk': 1,
      'name': 'Abs',
    },
    'muscles': [],
  }),
  Map<String, dynamic>.from({
    'pk': 4,
    'name': 'Standing calf raises 3',
    'decription': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. 2',
    'category': {
      'pk': 1,
      'name': 'Abs',
    },
    'muscles': [],
  }),
];

final categoriesMock = [
  Category(pk: 0, name: 'Arms'),
  Category(pk: 1, name: 'Legs'),
  Category(pk: 2, name: 'Chest'),
  Category(pk: 3, name: 'Abs'),
];

final musclesMock = [
  Muscle(pk: 0, name: 'Biceps'),
  Muscle(pk: 0, name: 'Triceps'),
  Muscle(pk: 0, name: 'Gluteus maximus'),
];