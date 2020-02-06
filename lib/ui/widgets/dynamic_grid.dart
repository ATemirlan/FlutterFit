import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:reactive/model/filter_entity.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/filter_enitity_tile.dart';
import 'package:tuple/tuple.dart';

class DynamicGrid extends StatelessWidget {
  final List<FilterEntity> entities;
  final List<FilterEntity> selectedEntities;
  final double fontSize;
  final Function(FilterEntity) onTap;
  final double width;
  final Color color;
  final Color selectedColor;
  final Color textColor;
  final Color selectedTextColor;

  DynamicGrid({
    this.width,
    this.entities,
    this.color,
    this.textColor,
    this.selectedColor,
    this.selectedTextColor,
    this.selectedEntities,
    this.onTap,
    this.fontSize = 14,
  });

  factory DynamicGrid.filterGrid({
    double width,
    List<FilterEntity> entities,
    List<FilterEntity> selectedEntities,
    Function(FilterEntity) onTap,
  }) {
    return DynamicGrid(
      color: Color.fromRGBO(255, 255, 255, 0.3),
      selectedColor: Colors.white,
      textColor: Colors.white,
      selectedTextColor: Colors.black,
      width: width,
      entities: entities,
      selectedEntities: selectedEntities,
      onTap: onTap,
    );
  }

  factory DynamicGrid.exerciseGrid({
    double width,
    List<FilterEntity> entities,
    List<FilterEntity> selectedEntities,
  }) {
    return DynamicGrid(
      color: Constants.purple,
      textColor: Colors.white,
      width: width,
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
      // spacing: 0.0, 
      // runSpacing: 0.0,
      alignment: WrapAlignment.start,
      crossAxisAlignment: WrapCrossAlignment.start,
      children: tiles,
    );

    double lineWidth = 0;
    int numberOfLines = 1;
    double lineHeight = 0.0;

    List<List<Widget>> columns = [];
    List<Widget> row = [];

    return Container(
      color: Colors.amberAccent,
      height: _getHeight(width) + 8,
      child: ListView.builder(
        padding: EdgeInsets.only(top: 4),
        physics: NeverScrollableScrollPhysics(),
        itemCount: columns.length,
        itemBuilder: (context, index) {
          final row = columns[index];
          if (index == 0) print(row);
          return Container(
            height: 44,
            child: Row(children: row),
          );
        },
      ),
    );
  }

  Widget chipDesign(String label, Color color) => Container(
        child: Chip(
          label: Text(
            label,
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: color,
          elevation: 4,
          shadowColor: Colors.grey[50],
          padding: EdgeInsets.all(4),
        ),
      );

  // Tuple with width and height
  Tuple2<double, double> _getTextSize(FilterEntity entity) {
    final renderParagraph = RenderParagraph(
      TextSpan(text: entity.name),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    );

    final padding = 0.0;

    return Tuple2(renderParagraph.getMaxIntrinsicWidth(48) + padding, 48);
  }

  double _getHeight(double width) {
    double lineWidth = 0;
    int numberOfLines = 1;
    double lineHeight = 0.0;

    entities.forEach((e) {
      final size = _getTextSize(e);
      lineHeight = size.item2;

      if (lineWidth + size.item1 <= width) {
        lineWidth += size.item1;
      } else {
        numberOfLines += 1;
        lineWidth = size.item1;
      }
    });

    return (numberOfLines * lineHeight).ceilToDouble();
  }
}
