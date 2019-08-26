import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/ui/widgets/target_widget.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';

enum ActivityCardType {
  library,
  workout,
}

class ActivityCard extends StatelessWidget {
  final Activity activity;
  final Function onTap;
  final Function onAddTap;
  final Function onRemoveTap;
  final ActivityCardType type;

  ActivityCard(
      {this.activity, this.type, this.onTap, this.onAddTap, this.onRemoveTap});

  factory ActivityCard.library(
      {final Activity activity, final Function onAddTap}) {
    return ActivityCard(
      activity: activity,
      onAddTap: onAddTap,
      type: ActivityCardType.library,
    );
  }

  factory ActivityCard.workout(
      {final Activity activity, final Function onRemoveTap}) {
    return ActivityCard(
      activity: activity,
      onRemoveTap: onRemoveTap,
      type: ActivityCardType.workout,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64.0,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: <Widget>[
            Expanded(
                child: type == ActivityCardType.workout
                    ? _workoutActivity()
                    : _libraryActivity()),
            Separator(),
          ],
        ),
      ),
    );
  }

  Widget _libraryActivity() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: <Widget>[
        Expanded(
          child: Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(Icons.fitness_center),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text(activity.title, style: Style.bodyBlack()),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: IconButton(icon: Icon(Icons.add), onPressed: onAddTap),
        ),
      ],
    );
  }

  Widget _workoutActivity() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: IconButton(icon: Icon(Icons.remove), onPressed: onRemoveTap),
        ),
        Expanded(
          child: Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(Icons.fitness_center),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text(activity.title, style: Style.bodyBlack()),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
