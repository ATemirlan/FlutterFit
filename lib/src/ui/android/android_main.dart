import 'package:flutter/material.dart';

class AndroidHomePage extends StatelessWidget {
  AndroidHomePage(this.tabController, this.tabs, this.containers);

  final tabController;
  final tabs;
  final containers;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Title'),
        bottom: TabBar(
          controller: tabController,
          tabs: tabs,
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: containers,
      ),
    );
  }
}
