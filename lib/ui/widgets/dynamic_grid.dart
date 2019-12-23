import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:reactive/model/filter_entity.dart';
import 'package:tuple/tuple.dart';

class DynamicGrid extends StatelessWidget {
  final List<FilterEntity> entities;
  final List<FilterEntity> selectedEntities;

  final _tileHeight = 44.0;
  final _spacing = 4.0;
  final _crossAxisCount = 100;

  final double fontSize;
  final Function(FilterEntity) onTap;

  final _mainAxisCount = 12;
  final _padding = 4.0;

  DynamicGrid({
    this.entities,
    this.selectedEntities,
    this.onTap,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width.round();

    if (entities.length == 0) return Container();

    final tiles =
        entities.map((e) => _tile(e, selectedEntities.contains(e))).toList();
    final _staggeredTiles = _getStaggeredTiles(width);

    return Container(
      height: _getHeight(_staggeredTiles, width),
      child: StaggeredGridView.count(
        crossAxisCount: _crossAxisCount,
        staggeredTiles: _staggeredTiles,
        children: tiles,
        mainAxisSpacing: _padding,
        crossAxisSpacing: _padding,
        padding: EdgeInsets.all(_padding),
      ),
    );
  }

  List<StaggeredTile> _getStaggeredTiles(int width) {
    return entities.map((e) {
      final textSize = _getTextSize(e);
      final w = textSize.item1 * _crossAxisCount / width;
      return StaggeredTile.count(w.round(), _mainAxisCount);
    }).toList();
  }

  Widget _tile(FilterEntity entity, bool isSelected) {
    final color =
        isSelected ? Colors.white : Color.fromRGBO(255, 255, 255, 0.3);
    final textColor = isSelected ? Colors.black : Colors.white;

    return Card(
      color: color,
      child: InkWell(
        borderRadius: BorderRadius.circular(4),
        onTap: () => onTap(entity),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(_padding),
            child: Text(
              entity.name ?? '',
              style: TextStyle(color: textColor),
            ),
          ),
        ),
      ),
    );
  }

  // Tuple with width and height
  Tuple2<double, double> _getTextSize(FilterEntity entity) {
    final renderParagraph = RenderParagraph(
      TextSpan(text: entity.name, style: TextStyle(fontSize: fontSize)),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    );

    final totalPadding = 32.0;

    return Tuple2(
      renderParagraph.getMinIntrinsicWidth(fontSize) + totalPadding,
      renderParagraph.getMaxIntrinsicHeight(fontSize) + totalPadding,
    );
  }

  double _getHeight(List<StaggeredTile> tiles, int width) {
    double lineWidth = 0;
    int numberOfLines = 1;
    double lineHeight = 44.0;

    entities.forEach((e) {
      final size = _getTextSize(e);
      lineHeight = size.item2;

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
