import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/alert_controller.dart';
import 'timebased_modal_page.dart';
import 'package:reactive/supproting/app_router.dart';

class AddTrainingSessionPage extends StatefulWidget {
  final Function(TrainingTemplate training) onSaved;
  final TrainingTemplate training;
  AddTrainingSessionPage(this.training, this.onSaved);

  @override
  _AddTrainingSessionPageState createState() => _AddTrainingSessionPageState();
}

class _AddTrainingSessionPageState extends State<AddTrainingSessionPage> {
  AddTrainingSessionBloc bloc = AddTrainingSessionBloc();
  ScrollController controller = ScrollController();
  TextEditingController textController;

  @override
  void initState() {
    if (widget.training != null) {
      bloc.dispatch(InitAddTrainingSessionEvent(widget.training));
      textController = TextEditingController(text: widget.training.title);
    }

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
        final activities = bloc.currentState.training.activities;

        if (state is ActivityAdded) {
          Timer(
              Duration(milliseconds: 100),
              () => controller.animateTo(controller.position.maxScrollExtent,
                  duration: Duration(milliseconds: 200), curve: Curves.linear));
        }

        return GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
          child: Scaffold(
            appBar: AppBar(
              elevation: 0.4,
              title: CupertinoTextField(
                controller: textController,
                textAlign: TextAlign.center,
                placeholder: 'Title',
                onChanged: (text) {
                  bloc.dispatch(TrainingSessionTitleChangedEvent(text));
                  textController.value = textController.value.copyWith(text: text);
                },
              ),
              actions: <Widget>[
                IconButton(
                  icon: Icon(CupertinoIcons.check_mark),
                  onPressed: () {
                    if (bloc.currentState.training.title != null) {
                      Navigator.pop(context);
                      widget.onSaved(bloc.currentState.training);
                    } else {
                      AlertController.showError(
                          context: context, error: 'Title cannot be empty');
                    }
                  },
                )
              ],
            ),
            body: ListView.builder(
              controller: controller,
              itemCount: activities.length + 1,
              itemBuilder: (context, index) {
                if (index == activities.length) {
                  return AddActivityView(
                    exerciseTap: () => AppRouter.toAddExercisePage(
                      context: context,
                      exercise: Activity.initialExercise(index),
                      onSave: (exercise) =>
                          bloc.dispatch(AddActivityEvent(exercise)),
                    ),
                    cardioTap: () => showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return TimeBasedActivityModalPage(
                          activity: Activity.initialCardio(index, 10.0),
                          step: 0.5,
                          inMinutes: true,
                          onSave: (context, activity) {
                            FocusScope.of(context).requestFocus(FocusNode());
                            bloc.dispatch(AddActivityEvent(activity));
                            Navigator.pop(context);
                          },
                        );
                      },
                    ),
                    restTap: () => showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return TimeBasedActivityModalPage(
                          activity: Activity.initialRest(index, 1.0),
                          step: 0.5,
                          inMinutes: false,
                          onSave: (context, activity) {
                            FocusScope.of(context).requestFocus(FocusNode());
                            bloc.dispatch(AddActivityEvent(activity));
                            Navigator.pop(context);
                          },
                        );
                      },
                    ),
                  );
                } else {
                  final activity = activities[index];
                  return Dismissible(
                    key: Key(activities[index].title),
                    direction: DismissDirection.endToStart,
                    confirmDismiss: (confirm) async {
                      final res = await AlertController.showDecision(
                        context: context,
                        title: 'Remove set?',
                      );
                      if (res) bloc.dispatch(RemoveActivityEvent(activity));
                      return res;
                    },
                    child: ActivityView(
                      activity: activity,
                      onTap: () {
                        if (activity.type == 'Exercise') {
                          AppRouter.toAddExercisePage(
                            context: context,
                            exercise: activity,
                            onSave: (exercise) =>
                                bloc.dispatch(ReplaceActivityEvent(exercise)),
                          );
                        } else {
                          return;
//                          final activityToPass = (activity is Cardio)
//                              ? Cardio(
//                                  id: activity.id,
//                                  title: activity.title,
//                                  duration: activity.duration)
//                              : Rest(
//                                  id: activity.id,
//                                  title: activity.title,
//                                  duration: activity.duration);
//
//                          showDialog(
//                            context: context,
//                            builder: (BuildContext context) {
//                              return TimeBasedActivityModalPage(
//                                activity: activityToPass,
//                                step: 0.5,
//                                inMinutes: false,
//                                onSave: (context, activity) {
//                                  FocusScope.of(context)
//                                      .requestFocus(FocusNode());
//                                  bloc.dispatch(ReplaceActivityEvent(activity));
//                                  Navigator.pop(context);
//                                },
//                              );
//                            },
//                          );
                        }
                      },
                    ),
                  );
                }
              },
            ),
          ),
        );
      },
    );
  }
}

class ActivityView extends StatelessWidget {
  final Activity activity;
  final Function onTap;

  ActivityView({this.activity, this.onTap});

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
  final Function exerciseTap;
  final Function cardioTap;
  final Function restTap;

  AddActivityView({this.exerciseTap, this.cardioTap, this.restTap});

  Widget activityTypeButton({Icon icon, Function onPressed}) {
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
              icon: Icon(Icons.fitness_center),
              onPressed: exerciseTap,
            ),
            activityTypeButton(
              icon: Icon(Icons.directions_run),
              onPressed: cardioTap,
            ),
            activityTypeButton(
              icon: Icon(Icons.access_time),
              onPressed: restTap,
            ),
          ],
        ),
      ),
    );
  }
}
