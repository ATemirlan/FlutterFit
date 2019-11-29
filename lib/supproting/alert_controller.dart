import 'package:flutter/material.dart';
import 'package:flutter_picker/flutter_picker.dart';
import 'package:reactive/model/model.dart';

class AlertController {
  static Future<bool> showDecision({BuildContext context, String title}) async {
    bool res = false;

    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          actions: <Widget>[
            FlatButton(
              child: Text('Yes'),
              onPressed: () {
                Navigator.of(context).pop();
                res = true;
              },
            ),
            FlatButton(
              child: Text('No'),
              onPressed: () {
                Navigator.of(context).pop();
                res = false;
              },
            ),
          ],
        );
      },
    );

    return res;
  }

  static showError({BuildContext context, String error}) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(error),
            actions: <Widget>[
              FlatButton(
                child: Text('OK'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        });
  }

//  static showExercisePicker({
//    BuildContext context,
//    ExerciseSet set,
//    Function(int, double) onConfirm,
//  }) {
//    final reps = Iterable<int>.generate(1000).toList();
//    final weights = List<double>.generate(1000, (i) => i * 2.5);
//
//    Picker(
//      adapter: PickerDataAdapter(isArray: true, pickerdata: [reps, weights]),
//      hideHeader: true,
//      selecteds: [reps.indexOf(set.reps), weights.indexOf(set.weight)],
//      cancelText: 'Cancel',
//      confirmText: 'OK',
//      title: Row(
//        mainAxisAlignment: MainAxisAlignment.spaceAround,
//        children: <Widget>[
//          Expanded(child: Center(child: Text('reps'))),
//          Expanded(child: Center(child: Text('kg'))),
//        ],
//      ),
//      selectedTextStyle: TextStyle(color: Colors.black),
//      onConfirm: (Picker picker, List value) =>
//          onConfirm(reps[value[0]], weights[value[1]]),
//    ).showDialog(context);
//  }

  static showTimeBasedPicker({
    BuildContext context,
    double selectedValue,
    Function(double) onConfirm,
  }) {
    final timeArray = List<double>.generate(1000, (i) => i * 0.5);
    Picker(
      adapter: PickerDataAdapter(isArray: true, pickerdata: [timeArray]),
      hideHeader: true,
      selecteds: [timeArray.indexOf(selectedValue)],
      cancelText: 'Cancel',
      confirmText: 'OK',
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          Expanded(child: Center(child: Text('Minutes'))),
        ],
      ),
      selectedTextStyle: TextStyle(color: Colors.black),
      onConfirm: (Picker picker, List value) => onConfirm(timeArray[value[0]]),
    ).showDialog(context);
  }
}
