import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class IosHomePage extends StatelessWidget {
  IosHomePage(this.tabController, this.tabs, this.containers);

  final tabController;
  final tabs;
  final containers;

  final titles = ['May', 'Food', 'Statistics', 'Settings'];
  @override
  Widget build(BuildContext context) {
    return Material(
      child: CupertinoTabScaffold(
        tabBar: CupertinoTabBar(
          inactiveColor: CupertinoColors.lightBackgroundGray,
          activeColor:  CupertinoColors.black,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home)),
            BottomNavigationBarItem(icon: Icon(Icons.fastfood)),
            BottomNavigationBarItem(icon: Icon(Icons.assessment)),
            BottomNavigationBarItem(icon: Icon(Icons.settings)),
          ],
        ),
        tabBuilder: (BuildContext context, int index) {
          return CupertinoTabView(
            builder: (BuildContext context) {
              return CupertinoPageScaffold(
                navigationBar: CupertinoNavigationBar(
                  middle: Text(titles[index]),
                ),
                child: SafeArea(child: containers[index]),
              );
            },
          );
        },
      ),
    );
  }
}
