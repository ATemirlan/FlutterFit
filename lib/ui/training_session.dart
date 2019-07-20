import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/model/model.dart';
import 'timebased_component.dart';
import 'package:reactive/supproting/app_router.dart';
import 'package:reactive/supproting/database.dart';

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
            onChanged: (text) {
              bloc.currentState.training.title = text;
            },
          ),
          actions: <Widget>[
            IconButton(
              icon: Icon(CupertinoIcons.check_mark),
              onPressed: () {
                DBProvider.db.addTraining(bloc.currentState.training);
              },
            )
          ],
        ),
        body: BlocBuilder(
          bloc: bloc,
          builder: (context, state) {
            DBProvider.db.fetchTrainings();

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
                      final res = await showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text('Remove activity?'),
                            actions: <Widget>[
                              FlatButton(
                                child: Text('Yes'),
                                onPressed: () {
                                  bloc.dispatch(RemoveActivityEvent(activity));
                                  Navigator.of(context).pop();
                                  return true;
                                },
                              ),
                              FlatButton(
                                child: Text('No'),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  return false;
                                },
                              ),
                            ],
                          );
                        },
                      );

                      return res;
                    },
                    child: ActivityView(activity, () {
                      if (activity is Exercise) {
                        AppRouter.toAddExercisePage(context, bloc, activity);
                      }
                    }),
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
  final Function onTap;

  ActivityView(this.activity, this.onTap);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 4.0, top: 4.0),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 60.0,
          child: Center(child: Text(activity.title)),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.0),
            color: Colors.deepOrangeAccent,
          ),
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
                AppRouter.toAddExercisePage(context, bloc, null);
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
                        bloc.dispatch(AddActivityEvent(Cardio(
                          id: null,
                          title: title,
                          duration: duration,
                        )));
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
                        bloc.dispatch(AddActivityEvent(Stretch(
                          id: null,
                          title: title,
                          duration: duration,
                        )));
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
                        bloc.dispatch(AddActivityEvent(Rest(
                          id: null,
                          title: title,
                          duration: duration,
                        )));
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
