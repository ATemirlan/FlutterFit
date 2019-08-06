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
        return isSmallScreen ? smallContent() : bigContent();
      },
    );
  }

  Widget smallContent() {
    return Scaffold(
      appBar: CupertinoNavigationBar(
        middle: Text('Dashboard'),
      ),
      body: _body(bloc.currentState.trainings),
    );
  }

  Widget bigContent() {
    return Scaffold(
      body: CustomScrollView(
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
    );
  }

  Widget _body(List<TrainingTemplate> templates) {
    return Column(
      children: <Widget>[
        Container(
          height: isSmallScreen ? 64 : 80,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Cell('322 kc', 'calories left'),
              VerticalSeparator(),
              Cell('64 kg', 'current weight'),
              VerticalSeparator(),
              Cell('70 kg', 'your goal'),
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

  Widget _meal() {
    return Container(
      height: isSmallScreen ? 140 : 200,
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
    final items = workouts
        .map(
          (workout) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: WorkoutCard(
              workout: workout,
              isNavigation: false,
              isSmallScreen: true,
              onTap: () {
                AppRouter.toStartWorkoutPage(context, workout);
              },
            ),
          ),
        )
        .toList();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text('Workouts', style: Style.header()),
              HeaderButton('Show all'),
            ],
          ),
        ),
        Expanded(
          child: CarouselSlider(
            enableInfiniteScroll: false,
            items: items,
          ),
        ),
      ],
    );
  }
}
