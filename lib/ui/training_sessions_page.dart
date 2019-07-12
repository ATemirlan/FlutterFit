import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/supproting/app_router.dart';
import 'package:reactive/blocs/bloc.dart';

class TrainingSessionsPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        title: Text('Training sessions'),
        elevation: 0.4,
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => AppRouter.toTrainingSessionsPage(context),
          )
        ],
      ),
      body: Container(
        color: Colors.white,
      ),
    );
  }
}
