import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';

import 'themes.dart';

class ExerciseSetWidget extends StatelessWidget {
  final ExerciseSet set;

  ExerciseSetWidget(this.set);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(
                child: Container(
                  width: 50,
                  child: Text('${set.reps}'),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('reps', style: Style.subTitle()),
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(
                child: Container(
                  width: 50,
                  child: Text('${set.weight}'),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('kg', style: Style.subTitle()),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
