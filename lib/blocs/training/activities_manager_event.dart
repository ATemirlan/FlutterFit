import 'package:meta/meta.dart';
import 'package:reactive/model/model.dart';

@immutable
abstract class ActivityManagerEvent {}

class FetchActivityManagerActivities implements ActivityManagerEvent {}

class AddNewActivity implements ActivityManagerEvent {
  final Activity newActivity;
  AddNewActivity(this.newActivity);
}

class RemoveActivityFromDatabase implements ActivityManagerEvent {
  final Activity activity;
  RemoveActivityFromDatabase(this.activity);
}

class UpdateActivity implements ActivityManagerEvent {
  final Activity activity;
  UpdateActivity(this.activity);
}