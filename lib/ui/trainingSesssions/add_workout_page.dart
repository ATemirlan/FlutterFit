import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/exercise.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/alert_controller.dart';
import 'package:reactive/supproting/app_router.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/exercise_card.dart';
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
  TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    _searchController = TextEditingController();
    _bloc.fetchActivities();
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
        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: CustomScrollView(
            physics: NeverScrollableScrollPhysics(),
            slivers: <Widget>[
              _appBar(),
              _body(),
            ],
          ),
        );
      },
    );
  }

  Widget _appBar() {
    return SliverAppBar(
      elevation: 0,
      expandedHeight: 120.0,
      actions: <Widget>[
        Padding(
          padding: const EdgeInsets.only(right: 16.0, top: 16.0),
          child: InkWell(child: Text('Next')),
        )
      ],
      flexibleSpace: Container(decoration: CommonWidgets.decoration),
      bottom: PreferredSize(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 8),
              child: Text('Add exercises', style: Style.title()),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                IconButton(
                  icon: CommonWidgets.icon(Assets.search),
                  onPressed: null,
                ),
                Expanded(
                  child: CupertinoTextField(
                    placeholder: 'Search...',
                    controller: _searchController,
                    decoration: BoxDecoration(color: Colors.transparent),
                  ),
                ),
                IconButton(
                  icon: CommonWidgets.icon(Assets.filter),
                  onPressed: () {
                    AppRouter.toFilterPage(
                      context: context,
                      onComplete: (category, muscles) =>
                          _bloc.applyFilter(category, muscles),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        preferredSize: Size(0.0, 12.0),
      ),
    );
  }

  Widget _body() {
    final width = MediaQuery.of(context).size.width * 0.85;

    return SliverFillRemaining(
      hasScrollBody: true,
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
            return Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: ListViewHeader(
                leading: Text('LIBRARY', style: Style.header()),
              ),
            );

          return ExerciseCard.library(
            exercise: exercises[index - 1],
            onAddTap: () => _bloc.dispatch(AddActivity(exercises[index - 1])),
          );
        },
      ),
    );
  }

  Widget _selected(double width) {
    final selectedExercises = _bloc.currentState.workout.activities;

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
        itemCount: selectedExercises.length + 1,
        itemBuilder: (context, index) {
          if (index == 0)
            return Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: ListViewHeader(
                leading: Text('SELECTED', style: Style.header()),
              ),
            );

          return ExerciseCard.workout(
            exercise: selectedExercises[index - 1],
            onRemoveTap: () {
              _bloc.dispatch(RemoveActivity(selectedExercises[index - 1]));
            },
          );
        },
      ),
    );
  }
}
