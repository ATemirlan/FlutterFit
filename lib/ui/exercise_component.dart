import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/model/model.dart';

class ExerciseComponent extends StatefulWidget {
  @override
  _ExerciseComponentState createState() => _ExerciseComponentState();
}

class _ExerciseComponentState extends State<ExerciseComponent> {
  TextEditingController controller;

  Exercise exercise =
      Exercise(type: ExerciseType.basic, target: [], sets: [], title: '');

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

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0.0,
      child: Container(
        height: 266,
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
                placeholder: 'title',
                onChanged: (text) {},
              ),
            ),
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
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: FlatButton(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0)),
                color: Colors.deepOrangeAccent,
                onPressed: () {},
                child: Text('add'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
