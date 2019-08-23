import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/model/model.dart';

class TimeBasedActivityModalPage extends StatefulWidget {
  final Activity activity;
  final double step;
  final bool inMinutes;
  final Function(BuildContext context, Activity activity) onSave;

  TimeBasedActivityModalPage({
    this.activity,
    this.step,
    this.inMinutes,
    this.onSave,
  });

  @override
  _TimeBasedActivityModalPageState createState() =>
      _TimeBasedActivityModalPageState();
}

class _TimeBasedActivityModalPageState
    extends State<TimeBasedActivityModalPage> {
  Activity activity;
  TextEditingController controller;

  @override
  void initState() {
    activity = widget.activity;
    controller = TextEditingController(text: activity.title);
    super.initState();
  }

  void _increment() {
    setState(() {
//      activity.duration += widget.step;
    });
  }

  void _decrement() {
    setState(() {
//      activity.duration -= widget.step;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0.0,
      child: Container(
        height: 166,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CupertinoTextField(
                controller: controller,
                textAlign: TextAlign.center,
                placeholder: '${activity.title}',
                onChanged: (text) {
                  activity.title = text;
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                FlatButton(onPressed: _decrement, child: Text('-')),
//                Text('${activity.duration} \'m\''),
                FlatButton(onPressed: _increment, child: Text('+')),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: FlatButton(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0)),
                color: Colors.deepOrangeAccent,
                child: Text('add'),
                onPressed: () =>
                    widget.onSave(context, activity),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
