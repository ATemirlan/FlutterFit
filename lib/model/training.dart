import 'activity.dart';

class Training {
  final int id;
  String title;
  List<Activity> activities;

  Training({this.id, this.title, this.activities});

  factory Training.initial() {
    return Training(
      id: null,
      title: 'title',
      activities: [],
    );
  }

  factory Training.fromJson(Map<String, dynamic> json) => Training(
        id: json['id'],
        title: json['title'],
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
      };
}
