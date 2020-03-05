import 'package:flutter/material.dart';
import 'package:reactive/core/model/model.dart';
import 'package:reactive/core/supproting/constsants.dart';
import 'package:reactive/core/supproting/utils.dart';
import 'widget.dart';

enum ExerciseTileType {
  library,
  workout,
}

class ExerciseTile extends StatelessWidget {
  final Exercise exercise;
  final Function onTap;
  final Function onAddTap;
  final Function onRemoveTap;
  final ExerciseTileType type;

  ExerciseTile({
    this.exercise,
    this.type,
    this.onTap,
    this.onAddTap,
    this.onRemoveTap,
  });

  factory ExerciseTile.library({
    final Exercise exercise,
    final Function onAddTap,
    final Function onTap,
  }) {
    return ExerciseTile(
      exercise: exercise,
      onAddTap: onAddTap,
      onTap: onTap,
      type: ExerciseTileType.library,
    );
  }

  factory ExerciseTile.workout({
    final Exercise exercise,
    final Function onRemoveTap,
  }) {
    return ExerciseTile(
      exercise: exercise,
      onRemoveTap: onRemoveTap,
      type: ExerciseTileType.workout,
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget body;

    switch (type) {
      case ExerciseTileType.library:
        body = _libraryExercise();
        break;
      case ExerciseTileType.workout:
        body = _workoutExercise();
        break;
    }

    return Column(children: [body, Separator()]);
  }

  Widget _libraryExercise() {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: _asset(),
      title: _text(exercise.name),
      subtitle: _text(exercise.category.name),
      trailing: IconButton(
        icon: Image.asset(Assets.add),
        onPressed: onAddTap,
      ),
      onTap: onTap,
    );
  }

  Widget _workoutExercise() {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: IconButton(
        icon: Image.asset(Assets.minus),
        onPressed: onRemoveTap,
      ),
      title: _text(exercise.name),
      subtitle: _text(exercise.category.name),
    );
  }

  Widget _asset() {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0),
      child: Image.asset(
        Utils.getAssetFromMuscles(exercise.muscles),
        height: 44,
        width: 32,
        fit: BoxFit.fill,
      ),
    );
  }

  Widget _text(String text) {
    return Text(
      text,
      style: TextStyle(fontSize: 17),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
