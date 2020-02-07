import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:reactive/model/filter_entity.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/filter_enitity_tile.dart';

class DynamicGrid extends StatelessWidget {
  final List<FilterEntity> entities;
  final List<FilterEntity> selectedEntities;
  final Function(FilterEntity) onTap;
  final Color color;
  final Color selectedColor;
  final Color textColor;
  final Color selectedTextColor;

  DynamicGrid({
    this.entities,
    this.color,
    this.textColor,
    this.selectedColor,
    this.selectedTextColor,
    this.selectedEntities,
    this.onTap,
  });

  factory DynamicGrid.filterGrid({
    List<FilterEntity> entities,
    List<FilterEntity> selectedEntities,
    Function(FilterEntity) onTap,
  }) {
    return DynamicGrid(
      color: Color.fromRGBO(255, 255, 255, 0.3),
      selectedColor: Colors.white,
      textColor: Colors.white,
      selectedTextColor: Colors.black,
      entities: entities,
      selectedEntities: selectedEntities,
      onTap: onTap,
    );
  }

  factory DynamicGrid.exerciseGrid({
    double width,
    List<FilterEntity> entities,
  }) {
    return DynamicGrid(
      color: Constants.purple,
      textColor: Colors.white,
      entities: entities,
      selectedEntities: [],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (entities.length == 0) return Container();

    final tiles = entities.map((e) {
      final isSelected = selectedEntities.contains(e);

      return FilterEntityTile(
        entity: e,
        onTap: onTap ?? (e) {},
        color: isSelected ? selectedColor : color,
        textColor: isSelected ? selectedTextColor : textColor,
      );
    }).toList();

    return Wrap(
      alignment: WrapAlignment.start,
      crossAxisAlignment: WrapCrossAlignment.start,
      children: tiles,
    );
  }

}
