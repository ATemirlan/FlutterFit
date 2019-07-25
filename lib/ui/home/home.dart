import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/supproting/app_router.dart';
import 'package:reactive/supproting/utils.dart';
import 'package:reactive/ui/trainingSesssions/training_sessions_page.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeBloc homeBloc = HomeBloc();
  PageController controller;

  @override
  void initState() {
    controller = PageController(
      initialPage: homeBloc.currentState.currentDayIndex,
      keepPage: false,
    );
    homeBloc.dispatch(FetchTrainingsEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      bloc: homeBloc,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0.0,
          title: BlocBuilder(
            bloc: homeBloc,
            builder: (context, state) {
              return Text(
                  '${Utils.readableDateFrom(homeBloc.currentState.date)}');
            },
          ),
          actions: <Widget>[
            IconButton(
              icon: Icon(Icons.fitness_center),
              onPressed: () => AppRouter.toTrainingSessionsPage(context),
            )
          ],
        ),
        body: Column(
          children: <Widget>[
            Container(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: ['M', 'T', 'W', 'T', 'F', 'S', 'S']
                      .map((str) => _weekDayWidget(str))
                      .toList(),
                ),
              ),
            ),
            Container(
              height: 44,
              color: Colors.white,
              child: BlocBuilder<HomeEvent, HomeState>(
                bloc: homeBloc,
                builder: (context, state) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 16.0, left: 16.0),
                    child: _weekWidget(homeBloc),
                  );
                },
              ),
            ),
            Container(height: 0.4, color: Colors.grey[300]),
            Expanded(
              child: BlocBuilder<HomeEvent, HomeState>(
                bloc: homeBloc,
                builder: (context, state) {
                  return PageView.builder(
                    controller: controller,
                    onPageChanged: (index) {
                      homeBloc.dispatch(DayPageViewChanged(index));
                    },
                    itemBuilder: (BuildContext context, int index) {
                      print('lengt: ${homeBloc.currentState.trainings.length}');
                      if (homeBloc.currentState.trainings.length > 0) {
                        return Container(
                          child: Center(
                            child: Text(
                                '${homeBloc.currentState.trainings.length}'),
                          ),
                        );
                      } else {
                        return Container(
                          child: Center(child: Text('')),
                        );
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    homeBloc.dispose();
    super.dispose();
  }

  Widget _weekWidget(HomeBloc bloc) {
    final date = bloc.currentState.date;

    final startOfWeek = date.subtract(Duration(days: date.weekday - 1));

    List<Widget> days = [];
    for (int i = 0; i < 7; i++) {
      days.add(_dayWidget(bloc, startOfWeek.add(Duration(days: i))));
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: days,
    );
  }

  Widget _dayWidget(HomeBloc bloc, DateTime date) {
    final formatter = DateFormat('yyyy-MM-dd');
    final isSelected =
        formatter.format(bloc.currentState.date) == formatter.format(date);
    return Container(
      width: 40,
      height: 40,
      child: RawMaterialButton(
        onPressed: () {
          bloc.dispatch(DayChooseEvent(date, controller));
        },
        child: Text(
          '${date.day}',
          style: TextStyle(color: isSelected ? Colors.white : Colors.black),
        ),
        shape: CircleBorder(),
        fillColor: isSelected ? Colors.red : Colors.white,
        elevation: 1.0,
      ),
    );
  }

  Widget _weekDayWidget(String day) {
    return Container(
      width: 40,
      height: 20,
      child: Center(
        child: Text(day, style: TextStyle(color: Colors.black, fontSize: 12.0)),
      ),
    );
  }
}
