import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/supproting/utils.dart';
import 'package:reactive/ui/widgets/dynamic_grid.dart';
import 'package:reactive/ui/widgets/navigation_bar.dart';
import 'package:reactive/ui/widgets/widget.dart';

class ExercisePage extends StatefulWidget {
  final Exercise exercise;
  final Function onTap;

  ExercisePage(this.exercise, this.onTap);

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
      trailling: SizedBox(
        height: 34.0,
        width: 34.0,
        child: IconButton(
          padding: EdgeInsets.zero, 
          icon: CommonWidgets.icon(Assets.add, Constants.purple, 30),
          // icon: Image.asset(Assets.add),
          // icon: Icon(, size: 28.0),
          onPressed: widget.onTap,
        ),
      ),
      flexibleSpace: Container(),
    );
  }

  Widget _body() {
    return SliverFillRemaining(
      child: Container(
        color: Colors.white,
        child: Column(
          children: <Widget>[
            _image(),
            _muscles(),
            _description(),
          ],
        ),
      ),
    );
  }
  
  Widget _image() {
    final height = MediaQuery.of(context).size.height;
    return Image.asset(
      Utils.getAssetFromMuscles(widget.exercise.muscles),
      height: height * 0.3,
      fit: BoxFit.fill,
    );
  }

  Widget _muscles() {
    if (widget.exercise.muscles.length == 0) return Container();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        ListViewHeader(leading: Text('MUSCLES INVOLVED')),
        DynamicGrid.exerciseGrid(
          entities: widget.exercise.muscles,
        ),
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
