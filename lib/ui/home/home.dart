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

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeBloc bloc = HomeBloc();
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
    return BlocBuilder(
      bloc: bloc,
      builder: (context, state) {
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
      },
    );
  }

  Widget _body(List<TrainingTemplate> templates) {
    return Column(
      children: <Widget>[
        Container(
          height: 80,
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
            Text(
              head,
              style: TextStyle(fontSize: 17.0),
            ),
            Text(subhead),
          ],
        )),
      ),
    );
  }

  Widget _meal() {
    return Container(
      height: 180,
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
    final items = workouts.map((workout) => _card(workout)).toList();
    return Column(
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

  Widget _card(TrainingTemplate workout) {
    List<Widget> activities = [];

    for (var i = 0; i < 3; i++) {
      if (i < workout.activities.length)
        activities.add(exerciseTile(workout.activities[i]));
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF7D00D5), Color(0xFF3A2A45)],
            begin: const FractionalOffset(0.0, 0.0),
            end: const FractionalOffset(1.1, 0.0),
            stops: [0.0, 1.0],
          ),
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
              left: 16.0, top: 16.0, right: 16.0, bottom: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(workout.title, style: Style.title()),
                ],
              ),
              Column(children: activities),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  PrimaryButton('Edit'),
                  PrimaryButton('Start'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget exerciseTile(Activity activity) {
    return Container(
      child: Center(
        child: Row(
          children: <Widget>[
            Text('• ', style: Style.body()),
            Text('${activity.title}', style: Style.body()),
          ],
        ),
      ),
    );
  }
}
