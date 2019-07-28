import 'package:flutter/material.dart';
import 'package:reactive/ui/main_container.dart';
import 'supproting/app_router.dart';
import 'package:flutter/cupertino.dart';
import 'ui/trainingSesssions/training_sessions_page.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: MainContainer(),
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          color: Colors.white,
          textTheme: TextTheme(
            title: TextStyle(
              color: Colors.black,
            ),
          ),
          iconTheme: IconThemeData(
            color: Colors.black,
          ),
        ),
        cupertinoOverrideTheme: CupertinoThemeData(
          textTheme: CupertinoTextThemeData(
            primaryColor: Colors.black,
          ),
        ),
      ),
    );
  }
}
