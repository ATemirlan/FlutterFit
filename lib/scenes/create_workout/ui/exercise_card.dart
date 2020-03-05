import 'package:flutter/material.dart';
import 'package:reactive/core/model/model.dart';
import 'package:reactive/core/supproting/constsants.dart';
import 'package:reactive/core/supproting/utils.dart';

class ExerciseCard extends StatelessWidget {
  final Exercise exercise;

  ExerciseCard({this.exercise});
  bool isChecked = false;
  
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        // IconButton(icon: Image.asset(Assets.add), onPressed: null),
        Checkbox(
          activeColor: Colors.amber,
          value: isChecked,
          checkColor: Colors.amber,
          hoverColor: Colors.blue,
          onChanged: (a) {

          },
        ),
        Expanded(child: _content()),
      ],
    );
  }

  Widget _content() {
    return Card(
        child: Row(
      children: <Widget>[
        _asset(),
        _text(exercise.name),
      ],
    ));
  }

  Widget _asset() {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0),
      child: Image.asset(
        Utils.getAssetFromMuscles(exercise.muscles),
        height: 44,
        width: 32,
        fit: BoxFit.fill,
      ),
    );
  }

  Widget _text(String text) {
    return Text(
      text,
      style: TextStyle(fontSize: 17),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
