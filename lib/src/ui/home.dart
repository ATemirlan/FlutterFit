import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/src/blocs/home_bloc.dart';
import 'package:reactive/src/blocs/home_event.dart';
import 'package:intl/intl.dart';

class WeekDayWidget extends StatelessWidget {
  WeekDayWidget(this.day);
  final String day;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 20,
      child: Center(
        child: Text(day, style: TextStyle(color: Colors.black, fontSize: 12.0)),
      ),
    );
  }
}

class DayWidget extends StatelessWidget {
  DayWidget(this.date);
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<HomeBloc>(context);
    final formatter = DateFormat('yyyy-MM-dd');
    final isSelected =
        formatter.format(bloc.currentState.date) == formatter.format(date);
    final startOfYear = DateTime(date.year, 1, 1);
    final newIndex = date.difference(startOfYear).inDays;
    return Container(
      width: 40,
      height: 40,
      child: RawMaterialButton(
        onPressed: () {
          bloc.dispatch(DayChooseEvent(date, newIndex));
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
}

class WeekWidget extends StatelessWidget {
  WeekWidget(this.index);
  final int index;

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<HomeBloc>(context);
    final date = bloc.currentState.date;

    final startOfWeek = date.subtract(Duration(days: date.weekday - 1));

    List<DayWidget> days = [];
    for (int i = 0; i < 7; i++) {
      days.add(DayWidget(startOfWeek.add(Duration(days: i))));
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: days,
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeBloc homeBloc = HomeBloc();
  PageController weekController;
  PageController dayController;

  @override
  void initState() {
    weekController = PageController(initialPage: homeBloc.currentState.date.weekday);
    dayController = PageController(initialPage: homeBloc.currentState.currentIndex);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      bloc: homeBloc,
      child: Column(
        children: <Widget>[
          Container(
            child: Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: ['M', 'T', 'W', 'T', 'F', 'S', 'S']
                    .map((str) => WeekDayWidget(str))
                    .toList(),
              ),
            ),
          ),
          Container(
            height: 44,
            child: BlocBuilder<HomeEvent, HomeState>(
              bloc: homeBloc,
              builder: (context, state) {
                return PageView.builder(
                  controller: weekController,
                  onPageChanged: (index) {
                    final currentIndex = state.date.weekday;
                    final currentDate = state.date;

                    final newDate = currentDate.subtract(Duration(days: 7 * (currentIndex - index)));
                    final newIndex = currentIndex - (currentIndex - index);

                    homeBloc.dispatch(DayChooseEvent(newDate, newIndex));
                  },
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 16.0, left: 16.0),
                      child: WeekWidget(index),
                    );
                  },
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<HomeEvent, HomeState>(
              bloc: homeBloc,
              builder: (context, state) {
                return PageView.builder(
                  controller: dayController,
                  onPageChanged: (index) {
                    print(index);
                    final currentIndex = state.currentIndex;
                    final currentDate = state.date;

                    final newDate = currentDate.subtract(Duration(days: currentIndex - index));
                    final newIndex = currentIndex - (currentIndex - index);

                    homeBloc.dispatch(DayChooseEvent(newDate, newIndex));
                  },
                  itemBuilder: (BuildContext context, int index) {
                    print('2: $index');
                    return Container(
                      child: Center(child: Text('Date: ${state.date}\nIndex: ${index}')),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    homeBloc.dispose();
    super.dispose();
  }
}
