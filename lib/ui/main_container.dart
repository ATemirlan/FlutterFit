import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/exercise.dart';
import 'package:reactive/model/muscle.dart';
import 'home/home.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MainContainer extends StatefulWidget {
  @override
  _MainContainerState createState() => _MainContainerState();
}

class _MainContainerState extends State<MainContainer>
    with SingleTickerProviderStateMixin {
  final List<Widget> tabs = [
    Tab(text: 'tab1'),
    Tab(text: 'tab2'),
  ];

  final containers = [
    HomeScreen(),
    Container(color: Colors.blue),
  ];

  TabController tabController;

  @override
  void initState() {
    tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        inactiveColor: CupertinoColors.lightBackgroundGray,
        activeColor: CupertinoColors.black,
        backgroundColor: Colors.white,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home)),
          BottomNavigationBarItem(icon: Icon(Icons.settings)),
        ],
      ),
      tabBuilder: (BuildContext context, int index) {
        return CupertinoTabView(
          builder: (BuildContext context) {
            return containers[index];
          },
        );
      },
    );
  }
}


