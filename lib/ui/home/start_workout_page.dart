import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/ui/widgets/workout_card.dart';

class StartWorkoutPage extends StatefulWidget {
  final TrainingTemplate workout;

  StartWorkoutPage(this.workout);

  @override
  _StartWorkoutPageState createState() => _StartWorkoutPageState();
}

class _StartWorkoutPageState extends State<StartWorkoutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: NeverScrollableScrollPhysics(),
        slivers: <Widget>[
          SliverAppBar(
            title: Text(widget.workout.title),
            expandedHeight: 180,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: widget.workout.id,
                child: WorkoutCard(widget.workout, true),
              ),
            ),
          ),
          SliverFillRemaining(
              child: Column(
            children: <Widget>[
              Expanded(
                child: Container(
                  color: Colors.white,

                ),
              )
            ],
          )),
        ],
      ),
    );
  }
}
