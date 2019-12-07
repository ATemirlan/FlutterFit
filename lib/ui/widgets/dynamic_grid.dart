import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class DynamicGrid extends StatelessWidget {
  final _tileHeight = 44.0;
  final _spacing = 4.0;
  final _crossAxisCount = 100;

  final List<String> strings;
  final double fontSize;

  DynamicGrid({
    this.strings,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width.round();

    if (strings.length == 0) return Container();

    final tiles = strings.map((str) => _tile(str)).toList();
    final staggeredTiles = _staggeredTiles(width);

    return Container(
      height: _getLength(staggeredTiles),
      child: StaggeredGridView.count(
        crossAxisCount: _crossAxisCount,
        staggeredTiles: staggeredTiles,
        children: tiles,
        mainAxisSpacing: _spacing,
        crossAxisSpacing: _spacing,
        padding: EdgeInsets.all(_spacing),
      ),
    );
  }

  List<StaggeredTile> _staggeredTiles(int width) {
    final totalPadding = 32;

    return strings.map((str) {
      RenderParagraph renderParagraph = RenderParagraph(
        TextSpan(
          text: str,
          style: TextStyle(fontSize: fontSize),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 1,
      );

      final textSize = renderParagraph.getMinIntrinsicWidth(fontSize).round();
      final w = (textSize + totalPadding) * _crossAxisCount / width;
      return StaggeredTile.count(w.round(), 10);
    }).toList();
  }

  Widget _tile(String title) {
    return Container(
      height: _tileHeight,
      color: Color.fromRGBO(255, 255, 255, 0.3),
      child: Center(
        child: Text(title, style: TextStyle(color: Colors.white)),
      ),
    );
  }

  double _getLength(List<StaggeredTile> staggeredTiles) {
    final lines = _getNumberOfLines(staggeredTiles);
    final height = lines * (_tileHeight);
    return height;
  }

  int _getNumberOfLines(List<StaggeredTile> staggeredTiles) {
    int totalLength = 0;

    staggeredTiles.forEach((t) {
      totalLength += t.crossAxisCellCount + _spacing.round() * 2;
    });

    return (totalLength / _crossAxisCount).ceil();
  }
}
