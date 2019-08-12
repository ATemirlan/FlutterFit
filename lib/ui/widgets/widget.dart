import 'package:flutter/material.dart';
import 'package:reactive/supproting/constsants.dart';
import 'themes.dart';

class CommonWidgets {

  static BoxDecoration decoration = BoxDecoration(
    borderRadius: BorderRadius.circular(4.0),
    gradient: LinearGradient(
      colors: [Color(0xFF7D00D5), Color(0xFF3A2A45)],
      begin: const FractionalOffset(0.0, 0.0),
      end: const FractionalOffset(1.1, 0.0),
      stops: [0.0, 1.0],
    ),
  );

}

class Field extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text('Workout title', style: Style.subTitle()),
        TextField(
          style: Style.body(),
          cursorColor: Colors.white,
          decoration: InputDecoration(
            enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.black12)),
            focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Constants.separatorColor)),
          ),

        ),
      ],
    );
  }
}


class Separator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(height: 0.5, color: Constants.separatorColor);
  }
}

class VerticalSeparator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 0.5, color: Constants.separatorColor);
  }
}

class PrimaryButton extends StatelessWidget {
  final String text;
  final Function onPressed;

  PrimaryButton({this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return RaisedButton(
      onPressed: onPressed,
      child: Text(text, style: Style.button()),
      color: Color(0xFFA339FA),
      elevation: 0.5,
    );
  }
}

class HeaderButton extends StatelessWidget {
  final String text;
  final Function onPressed;

  HeaderButton({this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FlatButton(
      onPressed: onPressed,
      child: Text(text, style: Style.header()),
    );
  }
}

class Cell extends StatelessWidget {
  final String head;
  final String subhead;

  Cell(this.head, this.subhead);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(head, style: TextStyle(fontSize: 17.0)),
              Text(subhead),
            ],
          ),
        ),
      ),
    );
  }
}


class SizeConfig {
  static MediaQueryData _mediaQueryData;
  static double screenWidth;
  static double screenHeight;
  static double blockSizeHorizontal;
  static double blockSizeVertical;

  static double _safeAreaHorizontal;
  static double _safeAreaVertical;
  static double safeBlockHorizontal;
  static double safeBlockVertical;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    blockSizeHorizontal = screenWidth / 100;
    blockSizeVertical = screenHeight / 100;

    _safeAreaHorizontal = _mediaQueryData.padding.left +
        _mediaQueryData.padding.right;
    _safeAreaVertical = _mediaQueryData.padding.top +
        _mediaQueryData.padding.bottom;
    safeBlockHorizontal = (screenWidth -
        _safeAreaHorizontal) / 100;
    safeBlockVertical = (screenHeight -
        _safeAreaVertical) / 100;
  }
}