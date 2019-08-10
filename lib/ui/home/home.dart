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

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeBloc bloc = HomeBloc();
  bool isSmallScreen;
  PageController controller;

  @override
  void initState() {
    bloc.dispatch(FetchTrainingsEvent());
    super.initState();
  }

  @override
  void dispose() {
    bloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    isSmallScreen = Utils.isSmall(screenHeight);

    return BlocBuilder(
      bloc: bloc,
      builder: (context, state) {
        final workouts = bloc.currentState.trainings;

        final slivers = workouts.length == 0
            ? [_navigationBar(), _buttons(), _emptyWorkouts()]
            : [
                _navigationBar(),
                _buttons(),
                _workoutHeaders(),
                _workouts(workouts)
              ];

        return Material(
          child: CustomScrollView(
            physics: workouts.length == 0 ? NeverScrollableScrollPhysics() : AlwaysScrollableScrollPhysics(),
            slivers: slivers,
          ),
        );
      },
    );
  }

  Widget _navigationBar() {
    return CupertinoSliverNavigationBar(
      largeTitle: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text('Dashboard'),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Text(
              'August, ${DateTime.now().day}',
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buttons() {
    return SliverList(
      delegate: SliverChildListDelegate([
        Container(
          height: isSmallScreen ? 80 : 100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Cell('10 000 kg', 'tonnage lifted'),
              VerticalSeparator(),
              Cell('64 kg', 'current weight'),
              VerticalSeparator(),
              Cell('70 kg', 'your goal'),
            ],
          ),
        ),
        Separator(),
      ]),
    );
  }

  Widget _workoutHeaders() {
    return SliverList(
      delegate: SliverChildListDelegate([
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text('MY WORKOUTS', style: Style.header()),
              HeaderButton(
                text: 'ADD',
                onPressed: () {
                  AppRouter.toAddTrainingSessionPage(
                    training: null,
                    context: context,
                    onSaved: (newWorkout) {},
                  );
                },
              ),
            ],
          ),
        ),
      ]),
    );
  }

  Widget _workouts(List<TrainingTemplate> workouts) {
    final items = workouts
        .map(
          (workout) => Card(
            elevation: 2.0,
            child: WorkoutCard(
              workout: workout,
              isNavigation: false,
              isSmallScreen: isSmallScreen,
              onTap: () => AppRouter.toStartWorkoutPage(context, workout),
              onStart: () {},
            ),
          ),
        )
        .toList();

    return SliverList(delegate: SliverChildListDelegate(items));
  }

  Widget _emptyWorkouts() {
    final emptyCard = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text('You currently don\'t have any workouts', style: Style.header()),
        SizedBox(height: 16.0),
        PrimaryButton(
          text: 'ADD WORKOUT',
          onPressed: () {
            AppRouter.toAddTrainingSessionPage(
              training: null,
              context: context,
              onSaved: (newWorkout) {},
            );
          },
        ),
      ],
    );

    return SliverFillRemaining(
      child: emptyCard,
    );
  }
}
