import 'package:flutter/material.dart';
import 'package:reactive/core/model/model.dart';
import 'package:reactive/core/supproting/constsants.dart';
import 'package:reactive/core/supproting/utils.dart';
import 'themes.dart';
import 'widget.dart';

enum ExerciseCardType {
  library,
  workout,
}

class ExerciseCard extends StatelessWidget {
  final Exercise exercise;
  final Function onTap;
  final Function onAddTap;
  final Function onRemoveTap;
  final ExerciseCardType type;

  ExerciseCard({
    this.exercise,
    this.type,
    this.onTap,
    this.onAddTap,
    this.onRemoveTap,
  });

  factory ExerciseCard.library({
    final Exercise exercise,
    final Function onAddTap,
    final Function onTap,
  }) {
    return ExerciseCard(
      exercise: exercise,
      onAddTap: onAddTap,
      onTap: onTap,
      type: ExerciseCardType.library,
    );
  }

  factory ExerciseCard.workout({
    final Exercise exercise,
    final Function onRemoveTap,
  }) {
    return ExerciseCard(
      exercise: exercise,
      onRemoveTap: onRemoveTap,
      type: ExerciseCardType.workout,
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget icon;

    switch (type) {
      case ExerciseCardType.library:
        icon = IconButton(icon: Image.asset(Assets.add), onPressed: onAddTap);
        break;
      case ExerciseCardType.workout:
        icon =
            IconButton(icon: Image.asset(Assets.minus), onPressed: onRemoveTap);
        break;
    }

    return Column(
      children: <Widget>[
        _body(icon),
        Separator(),
      ],
    );
  }

  Widget _body(Widget icon) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Image.asset(
          Utils.getAssetFromMuscles(exercise.muscles),
          height: 44,
          width: 32,
          fit: BoxFit.fill,
        ),
      ),
      title: Text(
        exercise.name,
        style: TextStyle(fontSize: 17),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        exercise.category.name,
        style: TextStyle(fontSize: 17),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: icon,
      onTap: onTap,
    );
  }
}
