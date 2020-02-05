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
    return Container(
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.0),
        color: color,
      ),
      child: InkWell(
        splashColor: Colors.transparent,
        onTap: () => onTap(entity),
        child: Center(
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
