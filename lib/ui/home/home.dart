import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/app_router.dart';
import 'package:reactive/supproting/utils.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';
import 'package:flutter_sparkline/flutter_sparkline.dart';
import 'package:reactive/ui/widgets/workout_card.dart';

class HomeScreen extends StatefulWidget {
//  final double screenHeight;
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeBloc bloc = HomeBloc();
  PageController controller;

  double cellHeight;
  double mealHeight;
  double workoutHeight;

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
    cellHeight = 80.0;
    mealHeight = 200.0;
    workoutHeight = screenHeight - cellHeight - mealHeight;

    print(screenHeight);
    print(workoutHeight);
    SizeConfig().init(context);

    return BlocBuilder(
      bloc: bloc,
      builder: (context, state) {
        return Scaffold(
          body: SliverSafeArea(
            sliver: CustomScrollView(
              physics: NeverScrollableScrollPhysics(),
              slivers: <Widget>[
                CupertinoSliverNavigationBar(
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
                ),
                SliverFillRemaining(child: _body(bloc.currentState.trainings)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _body(List<TrainingTemplate> templates) {
    return Column(
      children: <Widget>[
        Container(
          height: SizeConfig.blockSizeVertical * 10,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _cell('322 kc', 'calories left'),
              Container(width: 0.2, color: Colors.grey),
              _cell('64 kg', 'current weight'),
              Container(width: 0.2, color: Colors.grey),
              _cell('70 kg', 'your goal'),
            ],
          ),
        ),
        Separator(),
        _meal(),
        Separator(),
        Expanded(child: workouts(templates)),
      ],
    );
  }

  Widget _cell(String head, String subhead) {
    return Expanded(
      child: Container(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(head, style: TextStyle(fontSize: 17.0)),
              Text(subhead),
            ],
          ),
        ),
      ),
    );
  }

  Widget _meal() {
    return Container(
      height: SizeConfig.blockSizeVertical * 25,
      child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text('Meal', style: Style.header()),
                HeaderButton('Show all'),
              ],
            ),
          ),
          Expanded(
            child: Container(),
          ),
        ],
      ),
    );
  }

  Widget workouts(List<TrainingTemplate> workouts) {
    final items = workouts.map((workout) {
      return Padding(
        padding: const EdgeInsets.only(right: 16.0, left: 16.0),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF7D00D5), Color(0xFF3A2A45)],
              begin: const FractionalOffset(0.0, 0.0),
              end: const FractionalOffset(1.1, 0.0),
              stops: [0.0, 1.0],
            ),
          ),
          child: Column(
            children: <Widget>[
              Hero(tag: workout.id, child: WorkoutCard(workout, false)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  PrimaryButton(
                    text: 'Edit',
                    onPressed: () =>
                        AppRouter.toStartWokoutPage(context, workout),
                  ),
                  PrimaryButton(
                    text: 'Start',
                    onPressed: () =>
                        AppRouter.toStartWokoutPage(context, workout),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }).toList();

    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text('Workouts', style: Style.header()),
              HeaderButton('Show all'),
            ],
          ),
        ),
        Container(
          height: SizeConfig.blockSizeVertical * 20,
          child: CarouselSlider(
            enableInfiniteScroll: false,
            items: items,
            height: workoutHeight,
          ),
        ),
      ],
    );
  }
}
