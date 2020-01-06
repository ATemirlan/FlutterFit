import 'package:flutter/material.dart';
import 'package:reactive/model/filter_entity.dart';

class FilterEntityTile extends StatelessWidget {
  final FilterEntity entity;
  final Color color;
  final Color textColor;
  final Function(FilterEntity) onTap;

  FilterEntityTile({this.entity, this.color, this.textColor, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      elevation: 0,
      child: InkWell(
        splashColor: Colors.transparent,
        borderRadius: BorderRadius.circular(4),
        onTap: () => onTap(entity),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(4),
            child: Text(
              entity.name ?? '',
              style: TextStyle(color: textColor),
            ),
          ),
        ),
      ),
    );
  }
}
