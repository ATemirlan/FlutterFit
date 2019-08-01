import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/app_router.dart';
import 'package:reactive/supproting/utils.dart';
import 'package:carousel_slider/carousel_slider.dart';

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
        Container(height: 0.2, color: Colors.grey),
        _meal(),
        Container(height: 0.2, color: Colors.grey),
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
      height: 120,
    );
  }

  Widget workouts(List<TrainingTemplate> workouts) {
    final items = workouts.map((workout) => _card(workout)).toList();
    return CarouselSlider(
      enableInfiniteScroll: false,
      items: items,
    );
  }

  Widget _card(TrainingTemplate workout) {

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 0,
        color: Colors.deepPurple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: <Widget>[
              Text(workout.title),
              Text('Number of exercise: ${workout.activities.length}'),
            ],
          ),
        ),
      ),
    );
  }
}
