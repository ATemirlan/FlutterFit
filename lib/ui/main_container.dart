import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'dart:io';
import 'ios/ios_main.dart';
import 'android/android_main.dart';
import 'home.dart';
import 'training_session.dart';

class MainContainer extends StatefulWidget {
  @override
  _MainContainerState createState() => _MainContainerState();
}

class _MainContainerState extends State<MainContainer>
    with SingleTickerProviderStateMixin {
  final List<Widget> tabs = [
    Tab(text: 'tab1'),
    Tab(text: 'tab2'),
    Tab(text: 'tab3'),
  ];

  final containers = [
//    HomeScreen(),
    TrainingSession(),
    Container(color: Colors.blue),
    Container(color: Colors.grey),
    Container(color: Colors.green),
  ];

  TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return IosHomePage(tabController, tabs, containers);
    } else {
      return AndroidHomePage(tabController, tabs, containers);
    }
  }
}
