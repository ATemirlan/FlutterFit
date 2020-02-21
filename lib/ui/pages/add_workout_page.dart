import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/exercise.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/app_router.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/exercise_card.dart';
import 'package:reactive/ui/widgets/navigation_bar.dart';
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
  AddWorkoutBloc bloc = AddWorkoutBloc();
  ScrollController _scrollController = ScrollController();
  // TextEditingController _searchController;

  List<Exercise> exercises = [];
  List<Exercise> selectedExercises = [];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    // _searchController = TextEditingController();
    bloc.fetchExercises();
  }

  @override
  void dispose() {
    super.dispose();
  }

  _scrollListener() {
    if (_scrollController.offset >=
            _scrollController.position.maxScrollExtent &&
        !_scrollController.position.outOfRange) {
      bloc.fetchNextExercises();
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
        bloc: bloc,
        builder: (context, state) {
          if (state is FetchedExercisesState) {
            exercises = state.exercises;
          }

          if (state is SelectedExercisesChangedState) {
            selectedExercises = state.selectedExercises;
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
        itemCount: exercises.length + 1,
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
            exercise: exercises[index - 1],
            onTap: () => AppRouter.toExercisePage(
              context: context,
              exercise: exercises[index - 1],
              onTap: () => bloc.addExercise(exercises[index - 1]),
            ),
            onAddTap: () => bloc.addExercise(exercises[index - 1]),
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
          onComplete: (category, muscles) => bloc.applyFilter(
            category: category,
            muscles: muscles,
          ),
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
        itemCount: selectedExercises.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: ListViewHeader(
                  leading: Text('SELECTED', style: Style.header())),
            );
          }

          return ExerciseCard.workout(
            exercise: selectedExercises[index - 1],
            onRemoveTap: () =>
                bloc.removeExercise(selectedExercises[index - 1]),
          );
        },
      ),
    );
  }
}
