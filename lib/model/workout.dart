import 'activity.dart';

class Workout {
  final int id;
  final String title;
  final List<Activity> activities;

  Workout({this.id, this.title, this.activities});

  Workout copyWith({int id, String title, List<Activity> activities}) {
    return Workout(
      id: id ?? this.id,
      title: title ?? this.title,
      activities: activities ?? this.activities,
    );
  }

  factory Workout.initial() {
    return Workout(
      id: null,
      title: null,
      activities: [],
    );
  }

  factory Workout.fromJson(Map<String, dynamic> json) => Workout(
        id: json['id'],
        title: json['title'],
      );

  Map<String, dynamic> toMap() => {
        'id': null,
        'title': title,
      };
}
