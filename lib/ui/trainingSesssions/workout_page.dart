import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/alert_controller.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';
import 'timebased_modal_page.dart';
import 'package:reactive/supproting/app_router.dart';

class WorkoutPage extends StatefulWidget {
  final Function(TrainingTemplate training) onSaved;
  final TrainingTemplate training;
  WorkoutPage(this.training, this.onSaved);

  @override
  _WorkoutPageState createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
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

        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: GestureDetector(
            onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
            child: CustomScrollView(
              slivers: <Widget>[
                _appBar(),
                _exercises(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _appBar() {
    return SliverAppBar(
      elevation: 0,
      expandedHeight: 110.0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text('Add workout', style: Style.title()),
          FlatButton(
            onPressed: () {
              if (bloc.currentState.training.title != null) {
                Navigator.pop(context);
                widget.onSaved(bloc.currentState.training);
              } else {
                AlertController.showError(
                  context: context,
                  error: 'Title cannot be empty',
                );
              }
            },
            child: Text('Save', style: Style.button()),
          )
        ],
      ),
      flexibleSpace: Container(decoration: CommonWidgets.decoration),
      bottom: PreferredSize(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text('Workout title', style: Style.subTitle()),
              CupertinoTextField(
                decoration: BoxDecoration(
                  border: Border(
                      bottom: BorderSide(
                          color: Constants.separatorColor, width: 1.0)),
                ),
                padding: EdgeInsets.only(left: 0.0, top: 8.0, bottom: 8.0),
                placeholder: 'Text',
                cursorColor: Constants.separatorColor,
                controller: textController,
                onChanged: (text) {
                  bloc.dispatch(TrainingSessionTitleChangedEvent(text));
                  textController.value =
                      textController.value.copyWith(text: text);
                },
              ),
            ],
          ),
        ),
        preferredSize: Size(0.0, 0.0),
      ),
    );
  }

  Widget _exercises() {
    final activities = bloc.currentState.training.activities;

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index == activities.length) {
            return _addActivityCard();
          } else {
            return Container();
          }
        },
        childCount: activities.length + 1,
      ),
    );
  }

  Widget _addActivityCard() {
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

    return Padding(
      padding: const EdgeInsets.only(left: 16.0, bottom: 8.0, right: 16.0, top: 8.0),
      child: Card(
        child: InkWell(
          onTap: () {
            AppRouter.toAddExercisePage(
              context: context,
              exercise: null,
              onSave: () {

              },
            );
          },
          child: Container(
            height: 64.0,
            child: Center(child: Text('Add activity', style: Style.titleBlack())),
          ),
        ),
      ),
    );
  }

  Widget _activityCard() {
    return Card();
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
