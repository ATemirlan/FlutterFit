import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/model/model.dart';
import 'add_rest.dart';

class TrainingSession extends StatelessWidget {
  TrainingSessionBloc bloc = TrainingSessionBloc();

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
            if (bloc.currentState == ) {
              final ScrollController scrollController = ScrollController();
            }
            return ListView.builder(
              controller: scrollController,
              itemCount: activities.length + 1,
              itemBuilder: (context, index) {
                if (index == activities.length) {
                  return AddActivityView(bloc);
                } else {
                  return ActivityView(activities[index]);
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
    final Exercise exercise = Exercise(
        title: 'Strength',
        sets: [TimeSet(10.0)],
        target: [ExerciseTarget.fullBody],
        type: ExerciseType.basic);
    final Cardio cardio = Cardio('Swimming', 20.0);
    final Stretch stretch = Stretch(10.0);
    final Rest rest = Rest(2.0);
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
            activityTypeButton(Icon(Icons.fitness_center),
                () => bloc.dispatch(AddActivityEvent(exercise))),
            activityTypeButton(Icon(Icons.directions_run),
                () => bloc.dispatch(AddActivityEvent(cardio))),
            activityTypeButton(Icon(Icons.directions_walk),
                () => bloc.dispatch(AddActivityEvent(stretch))),
            activityTypeButton(Icon(Icons.access_time), () {
              showDialog(context: context, builder: (BuildContext context) {
                return AddRest(bloc);
              });
            }),
          ],
        ),
      ),
    );
  }
}
