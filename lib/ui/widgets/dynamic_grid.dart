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

  final _crossAxisCount = 100;
  final _mainAxisCount = 12;
  final _padding = 4.0;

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

      final en = FilterEntityTile(
        entity: e,
        onTap: onTap ?? (e) {},
        color: isSelected ? selectedColor : color,
        textColor: isSelected ? selectedTextColor : textColor,
      );

      return en;
    }).toList();

    final _staggeredTiles = _getStaggeredTiles(width);

    return Container(
      color: Colors.amberAccent,
      height: _getHeight(_staggeredTiles, width),
      child: StaggeredGridView.count(
        physics: NeverScrollableScrollPhysics(),
        crossAxisCount: _crossAxisCount,
        staggeredTiles: _staggeredTiles,
        children: tiles,
        mainAxisSpacing: _padding,
        crossAxisSpacing: _padding,
        padding: EdgeInsets.all(_padding),
      ),
    );
  }

  List<StaggeredTile> _getStaggeredTiles(double width) {
    return entities.map((e) {
      final textSize = _getTextSize(e);
      final w = textSize.item1 * _crossAxisCount / width;
      return StaggeredTile.count(w.ceil(), _mainAxisCount);
    }).toList();
  }

  // Tuple with width and height
  Tuple2<double, double> _getTextSize(FilterEntity entity) {
    final renderParagraph = RenderParagraph(
      TextSpan(text: entity.name),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    );

    return Tuple2(
      renderParagraph.getMaxIntrinsicWidth(44) + 16.0,
      50,
    );
  }

  double _getHeight(List<StaggeredTile> tiles, double width) {
    double lineWidth = 0;
    int numberOfLines = 1;
    double lineHeight = 0.0;

    entities.forEach((e) {
      final size = _getTextSize(e);
      lineHeight = size.item2 ;

      if (lineWidth + size.item1 < width) {
        lineWidth += size.item1;
      } else {
        numberOfLines += 1;
        lineWidth = size.item1;
      }
    });

    return (numberOfLines * lineHeight).ceilToDouble();
  }
}
