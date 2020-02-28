import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/core/model/model.dart';
import 'package:reactive/core/supproting/app_router.dart';
import 'package:reactive/core/supproting/utils.dart';
import 'package:reactive/core/widgets/themes.dart';
import 'package:reactive/core/widgets/widget.dart';
import 'package:reactive/core/widgets/workout_card.dart';
import 'package:reactive/scenes/home/bloc/home_bloc_barrel.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  HomeBloc bloc = HomeBloc();
  bool isSmallScreen;
  PageController controller;

  @override
  void initState() {
    bloc.add(FetchWorkouts());
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    isSmallScreen = Utils.isSmall(screenHeight);

    return BlocBuilder(
      bloc: bloc,
      builder: (context, state) {
        final workouts = bloc.state.workouts;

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
            physics: workouts.length == 0
                ? NeverScrollableScrollPhysics()
                : AlwaysScrollableScrollPhysics(),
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
        ListViewHeader(
          leading: Text('MY WORKOUTS', style: Style.header()),
          trailing: HeaderButton(
            text: 'ADD',
            onPressed: () {
              AppRouter.toWorkoutPage(
                training: null,
                context: context,
                onSaved: (newWorkout) => bloc.add(SaveWorkout(newWorkout)),
              );
            },
          ),
        )
      ]),
    );
  }

  Widget _workouts(List<Workout> workouts) {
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
            AppRouter.toWorkoutPage(
              training: null,
              context: context,
              // onSaved: (newWorkout) => bloc.dispatch(SaveWorkout(newWorkout)),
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
