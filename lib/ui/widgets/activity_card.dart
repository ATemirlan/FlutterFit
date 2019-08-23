import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/ui/widgets/target_widget.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';

class ActivityCard extends StatelessWidget {
  final Activity activity;
  final Function onTap;
  final Function onAddTap;
  ActivityCard({this.activity, this.onTap, this.onAddTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64.0,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: <Widget>[
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  Expanded(child: _activity()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: IconButton(icon: Icon(Icons.add), onPressed: onAddTap),
                  ),
                ],
              ),
            ),
            Separator(),
          ],
        ),
      ),
    );
  }

  Widget _activity() {
//    final targets = activity.targets.map((target) {
//      return Container(
//        height: 20,
//        child: TargetWidget(
//          title: target.title,
//          isSelected: false,
//          onPressed: () {},
//        ),
//      );
//    }).toList();

    return Container(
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
//                Row(children: targets)
              ],
            ),
          ),
        ],
      ),
    );
  }
}
