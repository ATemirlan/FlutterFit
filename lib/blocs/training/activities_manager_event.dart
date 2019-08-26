import 'package:meta/meta.dart';
import 'package:reactive/model/model.dart';

@immutable
abstract class ActivityManagerEvent {}

class FetchActivityManagerActivities implements ActivityManagerEvent {}

class AddNewActivity implements ActivityManagerEvent {
  final Activity newActivity;
  AddNewActivity(this.newActivity);
}

class RemoveActivities implements ActivityManagerEvent {
  final List<Activity> activities;
  RemoveActivities(this.activities);
}