import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/app_router.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/supproting/alert_controller.dart';

class TrainingSessionsPage extends StatefulWidget {
  @override
  _TrainingSessionsPageState createState() => _TrainingSessionsPageState();
}

class _TrainingSessionsPageState extends State<TrainingSessionsPage> {
  TrainingSessionBloc bloc = TrainingSessionBloc();

  @override
  void initState() {
    bloc.dispatch(FetchTrainingsFromDatabase());
    super.initState();
  }

  @override
  void dispose() {
    bloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        title: Text('Your sessions'),
        elevation: 0.4,
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              AppRouter.toAddTrainingSessionPage(
                context: context,
                onSaved: (training) {
                  print('on save');
                  for (final a in training.activities) {
                    print(a.position);
                  }
                  bloc.dispatch(SaveTrainingSessionEvent(training));
                },
              );
            },
          )
        ],
      ),
      body: Container(
        color: Colors.white,
        child: BlocBuilder(
          bloc: bloc,
          builder: (context, state) {
            final trainings = bloc.currentState.trainings;

            return ListView.builder(
              itemCount: trainings.length,
              itemBuilder: (_, index) {
                return Dismissible(
                  key: Key('${trainings[index].id}'),
                  direction: DismissDirection.endToStart,
                  confirmDismiss: (_) async {
                    final res = await AlertController.showDecision(
                      context: context,
                      title: 'Remove training?',
                    );
                    if (res)
                      bloc.dispatch(DeleteTrainingEvent(trainings[index]));
                    return res;
                  },
                  child: Container(
                    height: 60,
                    child: TrainingWidget(
                      training: trainings[index],
                      onTap: () => AppRouter.toAddTrainingSessionPage(
                        context: context,
                        training: trainings[index],
                        onSaved: (newTraining) {
//                          print('on save');
//                          for (final a in newTraining.activities) {
//                            print(a.position);
//                          }

                          bloc.dispatch(UpdateTrainingEvent(newTraining));
                        },
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class TrainingWidget extends StatelessWidget {
  final TrainingTemplate training;
  final Function onTap;

  TrainingWidget({this.training, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 4.0, top: 4.0),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 60.0,
          child: Center(child: Text(training.title)),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.0),
            color: Colors.deepOrangeAccent,
          ),
        ),
      ),
    );
  }
}
