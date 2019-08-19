import 'activity.dart';

class WorkoutTemplate {
  final int id;
  String title;
  List<Activity> activities;

  WorkoutTemplate({this.id, this.title, this.activities});

  factory WorkoutTemplate.initial() {
    return WorkoutTemplate(
      id: null,
      title: null,
      activities: [],
    );
  }

  factory WorkoutTemplate.fromJson(Map<String, dynamic> json) => WorkoutTemplate(
        id: json['id'],
        title: json['title'],
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
      };
}
