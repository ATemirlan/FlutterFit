import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';

import 'themes.dart';

class ExerciseSetWidget extends StatelessWidget {
  final ExerciseSet set;
  final bool readOnly;
  final TextEditingController repsController;
  final TextEditingController weightController;
  final Function(String) onRepsChanged;
  final Function(String) onWeightChanged;

  ExerciseSetWidget({
    this.set,
    this.readOnly,
    this.repsController,
    this.weightController,
    this.onRepsChanged,
    this.onWeightChanged,
  });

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
                  child: CupertinoTextField(
                    readOnly: readOnly,
                    textAlign: TextAlign.center,
                    placeholder: '10',
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.transparent)),
                    keyboardType: TextInputType.numberWithOptions(),
                    controller: TextEditingController(text: '${set.reps}'),
                    onChanged: (text) => onRepsChanged(text),
                  ),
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
                  width: 50.0,
                  child: CupertinoTextField(
                    readOnly: readOnly,
                    textAlign: TextAlign.center,
                    placeholder: '10.0',
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.transparent)),
                    controller: TextEditingController(text: '${set.weight}'),
                    keyboardType:
                        TextInputType.numberWithOptions(decimal: true),
                    onChanged: (text) => onWeightChanged(text),
                  ),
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
