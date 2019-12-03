import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/exercise.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/alert_controller.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/activity_card.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';

class AddWorkoutPage extends StatefulWidget {
  final Function(Workout training) onSaved;
  final Workout workout;
  AddWorkoutPage(this.workout, this.onSaved);

  @override
  _AddWorkoutPageState createState() => _AddWorkoutPageState();
}

class _AddWorkoutPageState extends State<AddWorkoutPage> {
  AddWorkoutBloc _bloc = AddWorkoutBloc();
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    _bloc.dispatch(FetchActivities());
  }

  @override
  void dispose() {
    super.dispose();
    _bloc.dispose();
  }

  _scrollListener() {
    if (_scrollController.offset >=
            _scrollController.position.maxScrollExtent &&
        !_scrollController.position.outOfRange) {
      print("reach the bottom");
//      _bloc.dispatch(FetchActivities());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder(
      bloc: _bloc,
      builder: (context, state) {
        return CupertinoPageScaffold(
          navigationBar: _appBar(),
          child: Material(
            child: SafeArea(
              bottom: false,
              child: _body(),
            ),
          ),
        );
      },
    );
  }

  Widget _appBar() {
    return CupertinoNavigationBar(
      actionsForegroundColor: Colors.black,
      padding: EdgeInsetsDirectional.zero,
      middle: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text('Add workout', style: Style.title()),
          FlatButton(
            onPressed: () {
              if (_bloc.currentState.workout.title != null) {
                Navigator.pop(context);
                widget.onSaved(_bloc.currentState.workout);
              } else {
                AlertController.showError(
                  context: context,
                  error: 'Title cannot be empty',
                );
              }
            },
            child: Text('Save', style: Style.button()),
          ),
        ],
      ),
    );
  }

  Widget _body() {
    final width = MediaQuery.of(context).size.width * 0.8;

    return Container(
      color: Colors.white,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: <Widget>[
          _library(width),
          _selected(width),
        ],
      ),
    );
  }

  Widget _library(double width) {
    List<Exercise> exercises = _bloc.currentState.allExercises;

    return Container(
      width: width,
      color: Colors.white,
      child: ListView.builder(
        padding: EdgeInsets.zero,
        controller: _scrollController,
        itemCount: exercises.length + 1,
        itemBuilder: (context, index) {
          if (index == 0)
            return ListViewHeader(
                leading: Text('ALL EXERCISES', style: Style.header()));
          return ExerciseCard.library(
            exercise: exercises[index - 1],
            onAddTap: () => _bloc.dispatch(AddActivity(exercises[index - 1])),
          );
        },
      ),
    );
  }

  Widget _selected(double width) {
    final workoutActivities = _bloc.currentState.workout.activities;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          left: BorderSide(
            color: Constants.separatorColor,
            width: 1,
          ),
        ),
      ),
      width: width,
      child: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: workoutActivities.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return ListViewHeader(
              leading: Text('SELECTED', style: Style.header()),
            );
          }
          return ExerciseCard.workout(
            exercise: workoutActivities[index - 1],
            onRemoveTap: () {
              _bloc.dispatch(RemoveActivity(workoutActivities[index - 1]));
            },
          );
        },
      ),
    );
  }
}
