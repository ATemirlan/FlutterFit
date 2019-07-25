import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class TimeBasedActivityModalPage extends StatefulWidget {
  final String title;
  final double basicDuration;
  final double step;
  final bool inMinutes;
  final Function(BuildContext context, String title, double duration) onPressed;
  TimeBasedActivityModalPage(
      {this.title, this.basicDuration, this.step, this.inMinutes, this.onPressed});

  @override
  _TimeBasedActivityModalPageState createState() =>
      _TimeBasedActivityModalPageState();
}

class _TimeBasedActivityModalPageState
    extends State<TimeBasedActivityModalPage> {
  double duration;
  String title ;
  TextEditingController controller;

  @override
  void initState() {
    duration = widget.basicDuration;
    controller = TextEditingController(text: widget.title);
    title = widget.title;
    super.initState();
  }

  void _increment() {
    setState(() {
      duration += widget.step;
    });
  }

  void _decrement() {
    setState(() {
      duration -= widget.step;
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
                style: TextStyle(fontSize: 22),
                controller: controller,
                textAlign: TextAlign.center,
                placeholder: '${widget.title}',
                onChanged: (text) {
                  title = text;
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                FlatButton(onPressed: _decrement, child: Text('-')),
                Text('$duration ${widget.inMinutes ? 'm' : 's'}'),
                FlatButton(onPressed: _increment, child: Text('+')),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: FlatButton(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0)),
                color: Colors.deepOrangeAccent,
                onPressed: () => widget.onPressed(context, title, widget.inMinutes ? duration * 60.0 : duration),
                child: Text('add'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
