import 'package:flutter/material.dart';
import 'package:reactive/supproting/constsants.dart';
import 'themes.dart';

class Separator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(height: 0.5, color: Constants.separatorColor);
  }
}

class PrimaryButton extends StatelessWidget {
  final String text;

  PrimaryButton(this.text);

  @override
  Widget build(BuildContext context) {
    return RaisedButton(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      onPressed: () {},
      child: Text(text, style: Style.button(),),
      color: Color(0xFFA339FA),
      elevation: 0.5,
    );
  }
}

class HeaderButton extends StatelessWidget {
  final String text;

  HeaderButton(this.text);

  @override
  Widget build(BuildContext context) {
    return FlatButton(
      onPressed: () {},
      child: Text(text, style: Style.header(),),
    );
  }
}

