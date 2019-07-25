import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'dart:io';
import 'ios/ios_main.dart';
import 'android/android_main.dart';
import 'home/home.dart';
import 'trainingSesssions/training_sessions_page.dart';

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
    HomeScreen(),
    TrainingSessionsPage(),
    Container(color: Colors.blue),
    Container(color: Colors.blue),
  ];

  TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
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
