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
        onTap: () => onTap(entity),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            entity.name ?? '',
            style: TextStyle(color: textColor),
            maxLines: 1,
          ),
        ),
      ),
    );
  }
}
