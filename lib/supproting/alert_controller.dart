import 'package:flutter/material.dart';

class AlertController {
  static Future<bool> showDecision({BuildContext context, String title}) async {
    bool res = false;

    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          actions: <Widget>[
            FlatButton(
              child: Text('Yes'),
              onPressed: () {
                Navigator.of(context).pop();
                res = true;
              },
            ),
            FlatButton(
              child: Text('No'),
              onPressed: () {
                Navigator.of(context).pop();
                res = false;
              },
            ),
          ],
        );
      },
    );

    return res;
  }
}
