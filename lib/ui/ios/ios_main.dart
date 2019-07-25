import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class IosHomePage extends StatelessWidget {
  IosHomePage(this.tabController, this.tabs, this.containers);

  final tabController;
  final tabs;
  final containers;

  final titles = ['May', 'Training Session', 'Settings'];
  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
        tabBar: CupertinoTabBar(
          inactiveColor: CupertinoColors.lightBackgroundGray,
          activeColor:  CupertinoColors.black,
          backgroundColor: Colors.white,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home)),
            BottomNavigationBarItem(icon: Icon(Icons.fitness_center)),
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
