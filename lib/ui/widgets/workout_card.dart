import 'package:flutter/material.dart';
import 'package:flutter_sparkline/flutter_sparkline.dart';
import 'package:reactive/supproting/app_router.dart';
import 'widget.dart';
import 'package:reactive/model/model.dart';
import 'themes.dart';

class WorkoutCard extends StatelessWidget {
  final TrainingTemplate workout;
  final bool isNavigation;
  final bool isSmallScreen;
  final Function onStart;
  final Function onEdit;
  final Function onTap;
  WorkoutCard({
    this.workout,
    this.isNavigation,
    this.isSmallScreen,
    this.onStart,
    this.onEdit,
    this.onTap,
  });



  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Hero(
        tag: workout.id,
        child: Material(
          child: Container(
            decoration: CommonWidgets.decoration,
            height: !isNavigation ? 226.0 : 150.0,
            child: Padding(
              padding: EdgeInsets.only(left: 16.0, right: 16.0, top: 8.0),
              child: isNavigation ? navigationContent() : cardContent(),
            ),
          ),
        ),
      ),
    );
  }

  Widget cardContent() {
    final sparkLine = Sparkline(
      data: [0.0, 1.0, 1.5, 2.0, 0.0, 0.0, -0.5, -1.0, -0.5, 0.0, 0.0],
      lineGradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.purple[800], Colors.purple[200]],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(workout.title, style: Style.title()),
            Text('Number of exercises: ${workout.activities.length}',
                style: Style.subTitle())
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: sparkLine,
        ),
        Row(
          children: <Widget>[
            Expanded(
              child: Column(
                children: <Widget>[
                  Text('7', style: Style.title()),
                  Text('times completed', style: Style.subTitle())
                ],
              ),
            ),
            Expanded(
              child: PrimaryButton(
                text: 'Start',
                onPressed: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget navigationContent() {
    final sparkLine = Sparkline(
      data: [0.0, 1.0, 1.5, 2.0, 0.0, 0.0, -0.5, -1.0, -0.5, 0.0, 0.0],
      lineGradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.purple[800], Colors.purple[200]],
      ),
    );

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 0.0),
          child: sparkLine,
        ),
      ],
    );
  }

  Widget exerciseTile(Activity activity) {
    return Container(
      child: Center(
        child: Row(
          children: <Widget>[
            Text('• ', style: Style.body()),
            Text('${activity.title}', style: Style.body()),
          ],
        ),
      ),
    );
  }
}
