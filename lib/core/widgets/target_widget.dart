import 'package:flutter/material.dart';
import 'package:reactive/core/supproting/constsants.dart';

class TargetWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final Function onPressed;

  TargetWidget({this.title, this.isSelected, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final mainColor = isSelected ? Constants.purple : Colors.grey[300];

    final selected = FlatButton(
      onPressed: onPressed,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      color: Colors.white,
      child: Text(
        title,
        style: TextStyle(color: mainColor),
      ),
    );

    final unselected = OutlineButton(
      onPressed: onPressed,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      highlightedBorderColor: mainColor,
      color: Colors.grey[300],
      borderSide: BorderSide(color: mainColor),
      child: Text(
        title,
        style: TextStyle(color: mainColor),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(left: 2.0, right: 2.0),
      child: isSelected ? selected : unselected,
    );
  }
}
