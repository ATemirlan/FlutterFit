import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/model/model.dart';

class ExerciseComponent extends StatefulWidget {
  @override
  _ExerciseComponentState createState() => _ExerciseComponentState();
}

class _ExerciseComponentState extends State<ExerciseComponent> {
  TextEditingController controller;

  Exercise exercise = Exercise(target: [], sets: [], title: '');

  @override
  void initState() {
    controller = TextEditingController(text: 'title');
    super.initState();
  }

  Widget targetTile(String title, bool isSelected, Function onPressed) {
    final mainColor = isSelected ? Colors.deepOrangeAccent : Colors.grey[300];
    return Padding(
      padding: const EdgeInsets.only(left: 2.0, right: 2.0),
      child: OutlineButton(
        onPressed: onPressed,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        highlightedBorderColor: mainColor,
        borderSide: BorderSide(color: mainColor),
        child: Text(
          title,
          style: TextStyle(color: mainColor),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final targets = ExerciseTarget.values;

    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CupertinoTextField(
            style: TextStyle(fontSize: 22),
            controller: controller,
            textAlign: TextAlign.center,
            placeholder: 'title',
            onChanged: (text) {},
          ),
        ),
        actions: <Widget>[
          IconButton(icon: Icon(CupertinoIcons.check_mark), onPressed: () => {})
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SizedBox(height: 8.0),
            Container(
              height: 34.0,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: targets.length,
                itemBuilder: (context, index) {
                  return targetTile(
                    targets[index].toString().split('.').last,
                    exercise.target.length > 0 &&
                        exercise.target.contains(targets[index]),
                    () {
                      setState(() {
                        if (exercise.target.contains(targets[index]))
                          exercise.target.remove(targets[index]);
                        else
                          exercise.target.add(targets[index]);
                      });
                    },
                  );
                },
              ),
            ),
            SizedBox(height: 8.0),
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: 1,
                itemBuilder: (context, index) {
                  return SetComponent();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SetComponent extends StatefulWidget {
  @override
  _SetComponentState createState() => _SetComponentState();
}

class _SetComponentState extends State<SetComponent> {
  double weight = 50;
  int numOfReps = 8;

  Widget _stepper(
      {String title, dynamic value, Function decrement, Function increment}) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(child: Text('$title')),
          Container(
            height: 30.0,
            child: Row(
              children: <Widget>[
                Container(
                  width: 30,
                  child: FlatButton(
                    onPressed: decrement,
                    child:
                        Center(child: Text('-', textAlign: TextAlign.center)),
                  ),
                ),
                Text('$value'),
                Container(
                  width: 30,
                  child: FlatButton(
                    onPressed: increment,
                    child:
                        Center(child: Text('+', textAlign: TextAlign.center)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0),
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: Colors.deepOrangeAccent,
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            _stepper(
              title: 'weight',
              value: weight,
              decrement: () {
                setState(() {
                  weight -= 10;
                });
              },
              increment: () {
                setState(() {
                  weight += 10;
                });
              },
            ),
            _stepper(
              title: 'reps',
              value: numOfReps,
              decrement: () {
                setState(() {
                  numOfReps -= 1;
                });
              },
              increment: () {
                setState(() {
                  numOfReps += 1;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
