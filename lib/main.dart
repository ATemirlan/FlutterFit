import 'package:flutter/material.dart';
import 'package:reactive/src/ui/main_container.dart';
import 'src/supproting/app_router.dart';
import 'package:flutter/cupertino.dart';
import 'src/ui/training_sessions_page.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: MainContainer(),
      theme: ThemeData(
        primaryColor: Colors.white,
      ),
    );
  }
}
