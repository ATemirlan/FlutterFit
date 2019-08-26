import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/app_router.dart';
import 'package:reactive/supproting/utils.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';
import 'package:reactive/ui/widgets/workout_card.dart';

class ActivityManager extends StatefulWidget {
  @override
  _ActivityManagerState createState() => _ActivityManagerState();
}

class _ActivityManagerState extends State<ActivityManager> {


  @override
  Widget build(BuildContext context) {
    return Material(
      child: CustomScrollView(
        slivers: <Widget>[
          _appBar(),
          _body(),
        ],
      ),
    );
  }

  Widget _appBar() {
    return CupertinoSliverNavigationBar(
      largeTitle: Text('Exercises'),
      trailing: IconButton(
        icon: Icon(Icons.edit),
        onPressed: () {},
      ),
    );
  }

  Widget _body() {
    return SliverList(
      delegate: SliverChildListDelegate([

      ]),
    );
  }
}
