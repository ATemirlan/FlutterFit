import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'ui/pages/main_container.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: MainContainer(),
      theme: ThemeData(),
    );
  }
}
