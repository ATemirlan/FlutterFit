import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/model/model.dart';
import 'timebased_component.dart';
import 'exercise_component.dart';

class TrainingSession extends StatelessWidget {
  TrainingSessionBloc bloc = TrainingSessionBloc();
  ScrollController controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      bloc: bloc,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0.4,
          title: CupertinoTextField(
            placeholder: 'Title',
            textAlign: TextAlign.center,
          ),
          actions: <Widget>[
            IconButton(
                icon: Icon(CupertinoIcons.check_mark), onPressed: () => {})
          ],
        ),
        body: BlocBuilder(
          bloc: bloc,
          builder: (context, state) {
            final activities = bloc.currentState.training.activities;

            if (state is TrainingSessionActivityAdded) {
              Timer(
                  Duration(milliseconds: 100),
                  () => controller.animateTo(
                      controller.position.maxScrollExtent,
                      duration: Duration(milliseconds: 200),
                      curve: Curves.linear));
            }

            return ListView.builder(
              controller: controller,
              itemCount: activities.length + 1,
              itemBuilder: (context, index) {
                if (index == activities.length) {
                  return AddActivityView(bloc);
                } else {
                  final activity = activities[index];
                  return Dismissible(
                    key: Key(activities[index].title),
                    direction: DismissDirection.endToStart,
                    confirmDismiss: (confirm) async {
                      bloc.dispatch(RemoveActivityEvent(activity));
                      activities.remove(activity);
                      return true;
                    },
                    child: ActivityView(activity),
                  );
                }
              },
            );
          },
        ),
      ),
    );
  }
}

class ActivityView extends StatelessWidget {
  final Activity activity;

  ActivityView(this.activity);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 4.0, top: 4.0),
      child: Container(
        height: 60.0,
        child: Center(child: Text(activity.title)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          color: Colors.deepOrangeAccent,
        ),
      ),
    );
  }
}

class AddActivityView extends StatelessWidget {
  final TrainingSessionBloc bloc;

  AddActivityView(this.bloc);

  Widget activityTypeButton(Icon icon, Function onPressed) {
    return Container(
      height: 44.0,
      width: 44.0,
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: IconButton(icon: icon, onPressed: onPressed),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 4.0, top: 4.0),
      child: Container(
        height: 60.0,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          color: Colors.deepOrangeAccent,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            activityTypeButton(
              Icon(Icons.fitness_center),
              () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return ExerciseComponent();
                  },
                );
              },
            ),
            activityTypeButton(
              Icon(Icons.directions_run),
              () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return TimeBasedActivityComponent(
                      title: 'Cardio',
                      basicDuration: 10,
                      step: 0.5,
                      inMinutes: true,
                      onPressed: (context, title, duration) {
                        FocusScope.of(context).requestFocus(FocusNode());
                        bloc.dispatch(
                            AddActivityEvent(Cardio(title, duration)));
                        Navigator.pop(context);
                      },
                    );
                  },
                );
              },
            ),
            activityTypeButton(
              Icon(Icons.directions_walk),
              () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return TimeBasedActivityComponent(
                      title: 'Stretch',
                      basicDuration: 120,
                      step: 20,
                      inMinutes: false,
                      onPressed: (context, title, duration) {
                        FocusScope.of(context).requestFocus(FocusNode());
                        bloc.dispatch(
                            AddActivityEvent(Stretch(title, duration)));
                        Navigator.pop(context);
                      },
                    );
                  },
                );
              },
            ),
            activityTypeButton(
              Icon(Icons.access_time),
              () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return TimeBasedActivityComponent(
                      title: 'Rest',
                      basicDuration: 60,
                      step: 10,
                      inMinutes: false,
                      onPressed: (context, title, duration) {
                        FocusScope.of(context).requestFocus(FocusNode());
                        bloc.dispatch(AddActivityEvent(Rest(title, duration)));
                        Navigator.pop(context);
                      },
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
