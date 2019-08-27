import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/supproting/utils.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';

class ActivityModalPage extends StatefulWidget {
  final Activity activity;
  final Function(BuildContext context, Activity activity) onSave;

  ActivityModalPage({
    this.activity,
    this.onSave,
  });

  @override
  _ActivityModalPageState createState() => _ActivityModalPageState();
}

class _ActivityModalPageState extends State<ActivityModalPage> {
  Activity activity;
  TextEditingController controller;
  int typeIndex = 0;
  bool isNew = true;

  @override
  void initState() {
    if (widget.activity != null) {
      activity = widget.activity;
      typeIndex =
          activity.type == Utils.enumToString(ActivityType.Exercise.toString())
              ? 0
              : 1;
      isNew = false;
    } else {
      activity = Activity.initialExercise();
    }

    controller = TextEditingController(text: activity.title);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0.0,
      child: Container(
        padding: EdgeInsets.zero,
        height: 166,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SizedBox(height: 16.0),
            Padding(
              padding: const EdgeInsets.all(0.0),
              child: CupertinoTextField(
                controller: controller,
                textAlign: TextAlign.center,
                placeholder: 'Title',
                onChanged: (text) {
                  activity.title = text;
                },
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                    child: Text('Activity based on:', style: Style.header()),
                  ),
                  CupertinoSegmentedControl(
                    pressedColor: Colors.purple[50],
                    borderColor: Constants.purple,
                    selectedColor: Constants.purple,
                    unselectedColor: Colors.white,
                    children: {0: Text('Set based'), 1: Text('Time based')},
                    onValueChanged: (index) {
                      setState(() {
                        typeIndex = index;
                        activity.type = index == 0
                            ? Utils.enumToString(ActivityType.Exercise.toString())
                            : Utils.enumToString(ActivityType.TimeBased.toString());
                      });
                    },
                    groupValue: typeIndex,
                  ),
                ],
              ),
            ),
            Separator(),
            Container(
              height: 44.0,
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: setControlButton(
                      title: 'Cancel',
                      style: TextStyle(fontSize: 16.0, color: Colors.red),
                      onTap: () => Navigator.of(context).pop(),
                    ),
                  ),
                  VerticalSeparator(),
                  Expanded(
                    child: setControlButton(
                      title: isNew ? 'Add' : 'Save',
                      style: TextStyle(fontSize: 16.0, color: Colors.black),
                      onTap: () {
                        Navigator.of(context).pop();
                        widget.onSave(context, activity);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget setControlButton({String title, Function onTap, TextStyle style}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        child: Center(child: Text('$title', style: style)),
      ),
    );
  }
}
