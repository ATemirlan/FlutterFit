import 'package:meta/meta.dart';
import 'package:reactive/model/model.dart';

@immutable
abstract class ActivityManagerEvent {}

class FetchActivityManagerActivities implements ActivityManagerEvent {}

class AddNewActivity implements ActivityManagerEvent {
  final Exercise newActivity;
  AddNewActivity(this.newActivity);
}

class RemoveActivityFromDatabase implements ActivityManagerEvent {
  final Exercise activity;
  RemoveActivityFromDatabase(this.activity);
}

class UpdateActivity implements ActivityManagerEvent {
  final Exercise activity;
  UpdateActivity(this.activity);
}