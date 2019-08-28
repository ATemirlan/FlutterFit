import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/app_router.dart';
import 'package:reactive/supproting/utils.dart';
import 'package:reactive/ui/widgets/activity_card.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';
import 'package:reactive/ui/widgets/workout_card.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import 'activity_modal_page.dart';

class ActivitiesManager extends StatefulWidget {
  @override
  _ActivitiesManagerState createState() => _ActivitiesManagerState();
}

class _ActivitiesManagerState extends State<ActivitiesManager> {
  final bloc = ActivitiesManagerBloc();

  @override
  void initState() {
    bloc.dispatch(FetchActivityManagerActivities());
    super.initState();
  }

  Future<bool> _onWillPop() async {
    Navigator.pop(context, true);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Exercises', style: Style.titleBlack()),
          backgroundColor: Colors.white,
          elevation: 0.8,
          iconTheme: IconThemeData(
            color: Colors.black, //change your color here
          ),
        ),
        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add),
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return ActivityModalPage(
                  activity: null,
                  onSave: (context, activity) {
                    bloc.dispatch(AddNewActivity(activity));
                  },
                );
              },
            );
          },
        ),
        body: BlocBuilder(
          bloc: bloc,
          builder: (context, state) {
            final activities = bloc.currentState.activities;
            return Container(
              color: Colors.white,
              child: ListView.builder(
                itemCount: activities.length,
                itemBuilder: (context, index) {
                  return Slidable(
                    actionPane: SlidableDrawerActionPane(),
                    actionExtentRatio: 0.25,
                    secondaryActions: <Widget>[
                      IconSlideAction(
                        caption: 'Delete',
                        color: Colors.red,
                        icon: Icons.delete,
                        onTap: () => bloc.dispatch(
                            RemoveActivityFromDatabase(activities[index])),
                      ),
                    ],
                    child: ActivityCard.activityManager(
                      activity: activities[index],
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return ActivityModalPage(
                              activity: activities[index],
                              onSave: (context, activity) {
                                Navigator.of(context).pop();
                                bloc.dispatch(UpdateActivity(activity));
                              },
                            );
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
