import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class DynamicGrid extends StatelessWidget {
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

    return Container(
      height: 100,
      child: StaggeredGridView.count(
        crossAxisCount: 100,
        staggeredTiles: _staggeredTiles(width),
        children: tiles,
        mainAxisSpacing: 4.0,
        crossAxisSpacing: 4.0,
        padding: const EdgeInsets.all(4.0),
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

      final textSize = renderParagraph.getMinIntrinsicWidth(14).round();
      final w = (textSize + totalPadding) * 100 / width;
      return StaggeredTile.count(w.round(), 10);
    }).toList();
  }

  Widget _tile(String title) {
    return Card(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        child: Container(
          color: Color.fromRGBO(255, 255, 255, 0.3),
          height: 44,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Text(title, style: TextStyle(color: Colors.white),),
            ),
          ),
        ),
      ),
    );
  }
}
