import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/ui/widgets/widget.dart';
import 'package:reactive/ui/widgets/workout_card.dart';

class StartWorkoutPage extends StatefulWidget {
  final Workout workout;
  StartWorkoutPage(this.workout);

  @override
  _StartWorkoutPageState createState() => _StartWorkoutPageState();
}

class _StartWorkoutPageState extends State<StartWorkoutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            title: Text(widget.workout.title),
            expandedHeight: 226,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: WorkoutCard(
                workout: widget.workout,
                isNavigation: true,
                isSmallScreen: true,
              ),
            ),
          ),

        ],
      ),
    );
  }

  Widget _body() {
    return Column(
      children: <Widget>[
        Expanded(
          child: Container(
            child: ListView.builder(
              padding: EdgeInsets.all(0.0),
              itemCount: widget.workout.activities.length,
              itemBuilder: (context, index) {
                return _activity(widget.workout.activities[index]);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _activity(Activity activity) {
    String subhead = '';
    if (activity.type == 'Exercise') {
//      subhead = '${activity.sets.length} sets';
    } else {
//      subhead = '${activity.duration} s';
    }

    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 8.0),
      child: Container(
        height: 44.0,
        color: Colors.white70,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text('${activity.title}'),
            Text('$subhead'),
          ],
        ),
      ),
    );
  }

  Widget _activityWithSets(Activity activity) {
    final child = activity.type == 'Exercise'
        ? _exercise(activity)
        : _timeBased(activity);

    return Padding(
      padding: const EdgeInsets.only(top: 8.0, left: 16.0, right: 16.0),
      child: Container(
        color: Colors.blue,
        child: child,
      ),
    );
  }

  Widget _exercise(Activity activity) {
//    final sets = activity.sets
//        .map((set) => _set(set, activity.sets.indexOf(set) + 1))
//        .toList();
//
//    return Container(
//      color: Colors.blue,
//      child: Column(
//        children: <Widget>[
//          Text('${activity.title}'),
//          Column(
//            children: sets,
//          ),
//        ],
//      ),
//    );
  }

  Widget _set(ExerciseSet set, int index) {
    return Container(
      height: 44.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          Text('Set $index'),
          setCell(set, true),
          setCell(set, false),
        ],
      ),
    );
  }

  Widget setCell(ExerciseSet set, bool isReps) {
    return Row(
      children: <Widget>[
        IconButton(icon: Icon(Icons.add_circle_outline), onPressed: () {}),
        Text('${isReps ? set.reps : set.weight}'),
        IconButton(icon: Icon(Icons.remove_circle), onPressed: () {}),
      ],
    );
  }

  Widget _timeBased(Activity activity) {
    return Container(
      color: Colors.deepPurple,
//      height: 44.0,
      child: Column(
        children: <Widget>[
          Text('${activity.title} ${activity.type}'),
          FlatButton(onPressed: () {}, child: Text('Done')),
        ],
      ),
    );
  }
}
