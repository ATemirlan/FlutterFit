import 'package:flutter/material.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';

class NavigationBar extends StatelessWidget {
  final double height;
  final String title;
  final Widget trailling;
  final Widget bottom;
  final Widget flexibleSpace;

  final Color accentColor;
  final Color textColor;

  NavigationBar({
    this.title,
    this.height,
    this.accentColor,
    this.textColor,
    this.bottom,
    this.trailling,
    this.flexibleSpace,
  });

  factory NavigationBar.white({
    String title,
    Widget trailling,
    Widget flexibleSpace,
  }) {
    return NavigationBar(
      title: title,
      height: 80,
      bottom: Container(),
      accentColor: Constants.purple,
      textColor: Colors.black,
      trailling: trailling ?? Container(),
      flexibleSpace:
          flexibleSpace ?? Container(decoration: CommonWidgets.decoration),
    );
  }

  factory NavigationBar.purple({
    String title,
    Widget trailling,
    Widget flexibleSpace,
  }) {
    return NavigationBar(
      title: title,
      height: 80,
      accentColor: Colors.white,
      textColor: Colors.white,
      bottom: Container(),
      trailling: trailling ?? Container(),
      flexibleSpace:
          flexibleSpace ?? Container(decoration: CommonWidgets.decoration),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      iconTheme: IconThemeData(color: accentColor),
      elevation: 0,
      expandedHeight: height,
      backgroundColor: Colors.white,
      actions: <Widget>[
        Padding(
          padding: const EdgeInsets.only(right: 16.0, top: 16.0),
          child: trailling,
        )
      ],
      flexibleSpace: flexibleSpace,
      bottom: PreferredSize(
        preferredSize: Size.zero,
        child: Padding(
          padding: const EdgeInsets.only(left: 16.0, bottom: 8.0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              title,
              style: TextStyle(fontSize: 24.0, color: textColor),
            ),
          ),
        ),
      ),
    );
  }
}
