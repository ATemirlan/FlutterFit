import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/model/model.dart';

class ExercisePage extends StatefulWidget {
  final Function(Exercise exercise) onSave;
  Exercise activity;
  ExercisePage(this.activity, this.onSave);

  @override
  _ExercisePageState createState() => _ExercisePageState();
}

class _ExercisePageState extends State<ExercisePage> {

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return null;
  }

}
