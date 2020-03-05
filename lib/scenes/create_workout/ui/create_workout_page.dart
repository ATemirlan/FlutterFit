import 'package:flutter/material.dart';
import 'package:reactive/core/model/model.dart';
import 'package:reactive/core/widgets/navigation_bar.dart';
import 'package:reactive/scenes/create_workout/ui/exercise_card.dart';

class CreateWorkoutPage extends StatefulWidget {
  final List<Exercise> exercises;

  CreateWorkoutPage({@required this.exercises});

  @override
  _CreateWorkoutPageState createState() => _CreateWorkoutPageState();
}

class _CreateWorkoutPageState extends State<CreateWorkoutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        physics: NeverScrollableScrollPhysics(),
        slivers: <Widget>[
          _appBar(),
          _body(),
        ],
      ),
    );
  }

  Widget _appBar() {
    return NavigationBar.purple(title: 'Create workout');
  }

  Widget _body() {
    return SliverFillRemaining(
      child: ListView(
        padding: EdgeInsets.zero,
        children: _exercises(),
      ),
    );
  }

  List<Widget> _exercises() {
    final exercises =
        widget.exercises.map((e) => ExerciseCard(exercise: e)).toList();
    return exercises;
  }
}
