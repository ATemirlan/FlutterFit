import 'activity.dart';

class TrainingTemplate {
  final int id;
  String title;
  List<Activity> activities;

  TrainingTemplate({this.id, this.title, this.activities});

  factory TrainingTemplate.initial() {
    return TrainingTemplate(
      id: null,
      title: null,
      activities: [],
    );
  }

  factory TrainingTemplate.fromJson(Map<String, dynamic> json) => TrainingTemplate(
        id: json['id'],
        title: json['title'],
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
      };
}
