import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class TrainingSession extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.4,
        title: CupertinoTextField(
          placeholder: 'Title',
          textAlign: TextAlign.center,
        ),
        actions: <Widget>[
          IconButton(icon: Icon(CupertinoIcons.check_mark), onPressed: () => {})
        ],
      ),
      body: ListView(
        children: <Widget>[AddActivityView()],
      ),
    );
  }
}

class AddActivityView extends StatelessWidget {
  Widget activityTypeButton(String title, Icon icon) {
    return Container(
      height: 44.0,
      width: 44.0,
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: IconButton(icon: icon, onPressed: () {
        print('add $title');
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        height: 60.0,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          color: Colors.deepOrangeAccent,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            activityTypeButton('Strength', Icon(Icons.fitness_center)),
            activityTypeButton('Cardio', Icon(Icons.directions_run)),
            activityTypeButton('Stretch', Icon(Icons.directions_walk)),
            activityTypeButton('Rest', Icon(Icons.access_time)),
          ],
        ),
      ),
    );
  }
}
