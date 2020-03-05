import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/core/model/model.dart';
import 'package:reactive/core/supproting/app_router.dart';
import 'package:reactive/core/supproting/constsants.dart';
import 'package:reactive/core/widgets/exercise_tile.dart';
import 'package:reactive/core/widgets/navigation_bar.dart';
import 'package:reactive/core/widgets/themes.dart';
import 'package:reactive/core/widgets/widget.dart';
import 'package:reactive/scenes/add_exercises/bloc/add_exercises_barrel.dart';

class AddExercisesPage extends StatefulWidget {
  final Function(Workout training) onSaved;
  final Workout workout;
  AddExercisesPage(this.workout, this.onSaved);

  @override
  _AddExercisesPageState createState() => _AddExercisesPageState();
}

class _AddExercisesPageState extends State<AddExercisesPage> {
  LibExercisesBloc _libBloc;
  SelectedExerciseBloc _selectedBloc;
  ScrollController _scrollController = ScrollController();

  List<Exercise> _exercises = [];
  List<Exercise> _selectedExercises = [];

  Category _category;
  List<Muscle> _muscles;

  @override
  void initState() {
    super.initState();
    _libBloc = LibExercisesBloc()..fetchExercises();
    _selectedBloc = SelectedExerciseBloc();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    super.dispose();
    _libBloc.close();
    _selectedBloc.close();
  }

  _scrollListener() {
    if (_scrollController.offset >=
            _scrollController.position.maxScrollExtent &&
        !_scrollController.position.outOfRange) {
      _libBloc.fetchNextExercises(
        category: _category,
        muscles: _muscles,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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
  }

  Widget _appBar() {
    return NavigationBar.purple(
      title: 'Add exercises',
      trailling: InkWell(
        onTap: () => AppRouter.toCreateWorkout(
          context: context,
          exercises: _selectedExercises,
        ),
        child: Text('Next'),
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
    return BlocBuilder(
      bloc: _libBloc,
      builder: (context, state) {
        if (state is ExercisesFetched) {
          _exercises = state.exercises;
        }

        return Container(
          width: width,
          color: Colors.white,
          child: ListView.builder(
            padding: EdgeInsets.zero,
            controller: _scrollController,
            itemCount: _exercises.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: ListViewHeader(
                    leading: Text('LIBRARY', style: Style.header()),
                    trailing: _filterButton(),
                  ),
                );
              }

              return ExerciseTile.library(
                exercise: _exercises[index - 1],
                onTap: () => AppRouter.toExercisePage(
                  context: context,
                  exercise: _exercises[index - 1],
                  onTap: () => _selectedBloc.addExercise(_exercises[index - 1]),
                ),
                onAddTap: () =>
                    _selectedBloc.addExercise(_exercises[index - 1]),
              );
            },
          ),
        );
      },
    );
  }

  Widget _filterButton() {
    return IconButton(
      icon: CommonWidgets.icon(Assets.filter, Colors.grey, 22),
      onPressed: () {
        AppRouter.toFilterPage(
          context: context,
          onComplete: (category, muscles) {
            _category = category;
            _muscles = muscles;
            _libBloc.fetchExercises(muscles: muscles, category: category);
          },
        );
      },
    );
  }

  Widget _selected(double width) {
    return BlocBuilder(
      bloc: _selectedBloc,
      builder: (context, state) {
        if (state is SelectedExercisesUpdated) {
          _selectedExercises = state.selectedExercises;
        }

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
            itemCount: _selectedExercises.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: ListViewHeader(
                      leading: Text('SELECTED', style: Style.header())),
                );
              }

              return ExerciseTile.workout(
                exercise: _selectedExercises[index - 1],
                onRemoveTap: () =>
                    _selectedBloc.removeExercise(_selectedExercises[index - 1]),
              );
            },
          ),
        );
      },
    );
  }
}
