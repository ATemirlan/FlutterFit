import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/ui/widgets/target_widget.dart';
import 'package:reactive/ui/widgets/themes.dart';

class ActivityCard extends StatelessWidget {
  final Activity activity;
  ActivityCard(this.activity);

  @override
  Widget build(BuildContext context) {
    final targets = activity.targets.map((target) {
      return Container(
        height: 20,
        child: TargetWidget(
          title: target.title,
          isSelected: false,
          onPressed: () {},
        ),
      );
    }).toList();

    return Card(
      child: Container(
        height: 64.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            Icon(Icons.fitness_center),
            Column(
              children: <Widget>[
                Text(activity.title, style: Style.titleBlack()),
                Row(children: targets)
              ],
            ),
            IconButton(icon: Icon(Icons.add), onPressed: () {}),
          ],
        ),
      ),
    );
  }

  Widget _activity() {
    return Card(
      elevation: 2.0,
      child: Container(),
    );
  }
}
