import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/dynamic_grid.dart';
import 'package:reactive/ui/widgets/navigation_bar.dart';
import 'package:reactive/ui/widgets/widget.dart';

class ExercisePage extends StatefulWidget {
  final Exercise exercise;
  ExercisePage(this.exercise);

  @override
  _ExercisePageState createState() => _ExercisePageState();
}

class _ExercisePageState extends State<ExercisePage> {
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
    return NavigationBar.white(
      title: widget.exercise.name,
      trailling: CommonWidgets.icon(Assets.add, Constants.purple),
      flexibleSpace: Container(),
    );
  }

  Widget _body() {
    return SliverFillRemaining(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _muscles(),
          _description(),
        ],
      ),
    );
  }

  Widget _muscles() {
    final width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        ListViewHeader(leading: Text('MUSCLES INVOLVED')),
        // DynamicGrid.exerciseGrid(
        //   width: width,
        //   entities: widget.exercise.muscles,
        // ),
      ],
    );
  }

  Widget _description() {
    return Column(
      children: <Widget>[
        ListViewHeader(leading: Text('ABOUT')),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(widget.exercise.description),
        ),
      ],
    );
  }
}
