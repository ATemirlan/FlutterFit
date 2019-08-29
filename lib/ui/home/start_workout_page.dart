import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/widget.dart';
import 'package:reactive/ui/widgets/workout_card.dart';

class GradientCheatingBorder extends Border {
  const GradientCheatingBorder({
    this.gradient,
    BorderSide top = BorderSide.none,
    BorderSide right = BorderSide.none,
    BorderSide bottom = BorderSide.none,
    BorderSide left = BorderSide.none,
  }) : super(top: top, right: right, bottom: bottom, left: left);

  const GradientCheatingBorder.fromBorderSide(BorderSide side, {this.gradient})
      : super.fromBorderSide(side);

  factory GradientCheatingBorder.all({
    Color color = const Color(0xFF000000),
    double width = 1.0,
    BorderStyle style = BorderStyle.solid,
    Gradient gradient,
  }) {
    final BorderSide side =
        BorderSide(color: color, width: width, style: style);
    return GradientCheatingBorder.fromBorderSide(side, gradient: gradient);
  }

  final Gradient gradient;

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    TextDirection textDirection,
    BoxShape shape = BoxShape.rectangle,
    BorderRadius borderRadius,
  }) {
    if (gradient != null) {
      canvas.drawRect(
        rect,
        Paint()
          ..shader = gradient.createShader(rect)
          ..style = PaintingStyle.fill,
      );
    }

    super.paint(
      canvas,
      rect,
      textDirection: textDirection,
      shape: shape,
      borderRadius: borderRadius,
    );
  }
}

class WorkoutPage extends StatefulWidget {
  final Workout workout;
  WorkoutPage(this.workout);

  @override
  _WorkoutPageState createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            title: Text(widget.workout.title),
            expandedHeight: 226,
            backgroundColor: Colors.transparent,
            elevation: 0.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.none,
              background: Container(
                decoration: CommonWidgets.decoration,
                alignment: Alignment.bottomCenter,
                child: WorkoutCard(
                  workout: widget.workout,
                  isNavigation: true,
                  isSmallScreen: true,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _body() {
    return CustomScrollView(
      slivers: <Widget>[
        SliverList(
          delegate: SliverChildListDelegate([
            WorkoutCard(
              workout: widget.workout,
              isNavigation: true,
              isSmallScreen: true,
            ),
          ]),
        ),
      ],
    );
    return Column(
      children: <Widget>[
        WorkoutCard(
          workout: widget.workout,
          isNavigation: true,
          isSmallScreen: true,
        ),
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
