import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/add_workout/bloc/add_workout_barrel.dart';
import 'package:reactive/core/model/model.dart';
import 'package:reactive/core/supproting/app_router.dart';
import 'package:reactive/core/supproting/constsants.dart';
import 'package:reactive/core/widgets/exercise_card.dart';
import 'package:reactive/core/widgets/navigation_bar.dart';
import 'package:reactive/core/widgets/themes.dart';
import 'package:reactive/core/widgets/widget.dart';

class AddWorkoutPage extends StatefulWidget {
  final Function(Workout training) onSaved;
  final Workout workout;
  AddWorkoutPage(this.workout, this.onSaved);

  @override
  _AddWorkoutPageState createState() => _AddWorkoutPageState();
}

class _AddWorkoutPageState extends State<AddWorkoutPage> {
  AddWorkoutBloc _bloc;
  ScrollController _scrollController = ScrollController();

  List<Exercise> _exercises = [];
  List<Exercise> _selectedExercises = [];

  Category _category;
  List<Muscle> _muscles;

  @override
  void initState() {
    super.initState();
    _bloc = AddWorkoutBloc()..fetchExercises();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    super.dispose();
    _bloc.close();
  }

  _scrollListener() {
    if (_scrollController.offset >=
            _scrollController.position.maxScrollExtent &&
        !_scrollController.position.outOfRange) {
      _bloc.fetchNextExercises(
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
        onTap: () {},
        child: Text('Next'),
      ),
    );
  }

  Widget _body() {
    final width = MediaQuery.of(context).size.width * 0.85;
    return SliverFillRemaining(
      hasScrollBody: true,
      child: BlocBuilder(
        bloc: _bloc,
        builder: (context, state) {
          if (state is ExercisesFetched) {
            _exercises = state.exercises;
          }

          if (state is SelectedExercisesUpdated) {
            _selectedExercises = state.selectedExercises;
          }

          return ListView(
            scrollDirection: Axis.horizontal,
            children: <Widget>[
              _library(width),
              _selected(width),
            ],
          );
        },
      ),
    );
  }

  Widget _library(double width) {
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

          return ExerciseCard.library(
            exercise: _exercises[index - 1],
            onTap: () => AppRouter.toExercisePage(
              context: context,
              exercise: _exercises[index - 1],
              onTap: () => _bloc.addExercise(_exercises[index - 1]),
            ),
            onAddTap: () => _bloc.addExercise(_exercises[index - 1]),
          );
        },
      ),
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
            _bloc.fetchExercises(muscles: muscles, category: category);
          },
        );
      },
    );
  }

  Widget _selected(double width) {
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

          return ExerciseCard.workout(
            exercise: _selectedExercises[index - 1],
            onRemoveTap: () =>
                _bloc.removeExercise(_selectedExercises[index - 1]),
          );
        },
      ),
    );
  }
}
