import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/alert_controller.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/activity_card.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';
import 'package:reactive/supproting/app_router.dart';

class WorkoutPage extends StatefulWidget {
  final Function(Workout training) onSaved;
  final Workout workout;
  WorkoutPage(this.workout, this.onSaved);

  @override
  _WorkoutPageState createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  AddWorkoutBloc bloc = AddWorkoutBloc();
  ScrollController controller = ScrollController();
  TextEditingController textController;

  @override
  void initState() {
    if (widget.workout != null) {
      bloc.dispatch(InitAddWorkoutEvent(widget.workout));
      textController = TextEditingController(text: widget.workout.title);
    }

    bloc.dispatch(FetchActivities());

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
//        if (state is ActivityAdded) {
//          Timer(
//              Duration(milliseconds: 100),
//              () => controller.animateTo(controller.position.maxScrollExtent,
//                  duration: Duration(milliseconds: 200), curve: Curves.linear));
//        }

        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: GestureDetector(
            onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
            child: CustomScrollView(
              physics: NeverScrollableScrollPhysics(),
              slivers: <Widget>[
                _appBar(),
                _body(),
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
//              if (bloc.currentState.training.title != null) {
//                Navigator.pop(context);
//                widget.onSaved(bloc.currentState.training);
//              } else {
//                AlertController.showError(
//                  context: context,
//                  error: 'Title cannot be empty',
//                );
//              }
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
                placeholder: 'Title',
                style: Style.body(),
                cursorColor: Constants.separatorColor,
                controller: textController,
                onChanged: (text) {
                  bloc.dispatch(WorkoutTitleChanged(text));
                  textController.value =
                      textController.value.copyWith(text: text);
                },
              ),
            ],
          ),
        ),
        preferredSize: Size(0.0, 11.0),
      ),
    );
  }

  Widget _body() {
    final width = MediaQuery.of(context).size.width * 0.8;

    return SliverFillRemaining(
      hasScrollBody: true,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: <Widget>[
          _library(width),
          _selected(width),
        ],
      ),
    );
  }

  Widget _library(double width) {
    List<Activity> activities = [];

    if (bloc.currentState is ActivitiesFetched) {
      activities = (bloc.currentState as ActivitiesFetched).allActivities;
    }

    return Container(
      width: width,
      color: Colors.white,
      child: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: activities.length + 1,
        itemBuilder: (context, index) {
          if (index == activities.length) {
            return _addActivityCard();
          } else {
            return Hero(
              tag: activities[index].id,
              child: ActivityCard(
                activity: activities[index],
                onAddTap: () {
                  bloc.dispatch(AddActivity(activities[index]));
                },
                onTap: () {
//                  AppRouter.toAddExercisePage(
//                    context: context,
//                    exercise: activities[index],
//                    onSave: (activity) {
//                      bloc.dispatch(ReplaceActivity(activity));
//                    },
//                  );
                },
              ),
            );
          }
        },
      ),
    );
  }

  Widget _selected(double width) {
    if (bloc.currentState is ActivityChangedState) {
      final workout = (bloc.currentState as ActivityChangedState).workout;
      print('----');
      print(workout.activities);
    }

    return Container(
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: Constants.separatorColor,
            width: 1,
          ),
        ),
      ),
      width: width,
    );
  }

  Widget _addActivityCard() {
    return InkWell(
      onTap: () {
        AppRouter.toAddExercisePage(
          context: context,
          exercise: null,
          onSave: (activity) => bloc.dispatch(AddActivity(activity)),
        );
      },
      child: Container(
        height: 44.0,
        child: Column(
          children: <Widget>[
            Expanded(child: Center(child: Text('Add new activity', style: Style.bodyBlack()))),
            Separator(),
          ],
        ),
      ),
    );
  }
}
