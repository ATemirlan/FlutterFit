import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/blocs/bloc.dart';

class ExercisePage extends StatefulWidget {
  final Function onSave;
  Exercise exercise;
  ExercisePage(this.exercise, this.onSave);

  @override
  _ExercisePageState createState() => _ExercisePageState();
}

class _ExercisePageState extends State<ExercisePage> {
  ExerciseBloc bloc = ExerciseBloc();
  TextEditingController controller;

  List<ExerciseTarget> targets;
  double lastWeight = 50;
  int lastReps = 8;

  @override
  void initState() {
    bloc.dispatch(InitWithExercise(widget.exercise));
    controller =
        TextEditingController(text: '${bloc.currentState.exercise.title}');
    targets = ExerciseTargets.values.map((val) {
      return ExerciseTarget(title: val.toString().split('.').last);
    }).toList();
    super.initState();
  }

  void dispose() {
    bloc.dispose();
    super.dispose();
  }

  Widget targetTile({String title, bool isSelected, Function onPressed}) {
    final mainColor = isSelected ? Colors.deepOrangeAccent : Colors.grey[300];
    return Padding(
      padding: const EdgeInsets.only(left: 2.0, right: 2.0),
      child: OutlineButton(
        onPressed: onPressed,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        highlightedBorderColor: mainColor,
        borderSide: BorderSide(color: mainColor),
        child: Text(
          title,
          style: TextStyle(color: mainColor),
        ),
      ),
    );
  }

  void updateLastValues(RepsSet set, int index) {
    if (index == bloc.currentState.exercise.sets.length - 1) {
      lastWeight = set.weight;
      lastReps = set.reps;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CupertinoTextField(
            style: TextStyle(fontSize: 22),
            controller: controller,
            textAlign: TextAlign.center,
            placeholder: 'title',
            onChanged: (text) => bloc.dispatch(TitleChangedEvent(text)),
          ),
        ),
        actions: <Widget>[
          IconButton(
            icon: Icon(CupertinoIcons.check_mark),
            onPressed: () => widget.onSave,
          ),
        ],
      ),
      body: BlocBuilder(
        bloc: bloc,
        builder: (context, state) {
          final exercise = bloc.currentState.exercise;
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                SizedBox(height: 8.0),
                Container(
                  height: 34.0,
                  child: ListView.builder(
                    key: Key('Targets'),
                    scrollDirection: Axis.horizontal,
                    itemCount: targets.length,
                    itemBuilder: (context, index) {
                      return targetTile(
                        title: targets[index].title,
                        isSelected: bloc.currentState.exercise.targets
                            .contains(targets[index]),
                        onPressed: () {
                          bloc.dispatch(TargetTapEvent(targets[index]));
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: 8.0),
                Expanded(
                  child: ListView.builder(
                    key: Key('Sets'),
                    scrollDirection: Axis.vertical,
                    itemCount: exercise.sets.length + 1,
                    itemBuilder: (context, index) {
                      if (index == exercise.sets.length) {
                        ExerciseSet set =
                            RepsSet(reps: lastReps, weight: lastWeight);
                        return AddSetComponent(
                          onTap: () => bloc.dispatch(SetAddedEvent(set)),
                        );
                      } else {
                        RepsSet set = exercise.sets[index];
                        return Dismissible(
                          key: Key((set.weight + set.reps + index).toString()),
                          direction: DismissDirection.endToStart,
                          confirmDismiss: (_) async {
                            final res = await showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text('Remove set?'),
                                  actions: <Widget>[
                                    FlatButton(
                                      child: Text('Yes'),
                                      onPressed: () {
                                        bloc.dispatch(SetRemovedEvent(set));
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
                          child: SetComponent(
                            set: set,
                            incrementReps: () =>
                                bloc.dispatch(RepsChanged(set, 1)),
                            decrementReps: () =>
                                bloc.dispatch(RepsChanged(set, -1)),
                            incrementWeight: () =>
                                bloc.dispatch(WeightChanged(set, 10.0)),
                            decrementWeight: () =>
                                bloc.dispatch(WeightChanged(set, -10.0)),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class AddSetComponent extends StatelessWidget {
  final Function onTap;
  AddSetComponent({this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 4.0, top: 4.0),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 60.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.0),
            color: Colors.deepOrangeAccent,
          ),
          child: Center(child: Text('New set')),
        ),
      ),
    );
  }
}

class SetComponent extends StatelessWidget {
  final RepsSet set;
  final Function decrementWeight;
  final Function decrementReps;
  final Function incrementWeight;
  final Function incrementReps;

  SetComponent({
    this.set,
    this.decrementWeight,
    this.decrementReps,
    this.incrementWeight,
    this.incrementReps,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(left: 16.0, right: 16.0, top: 4.0, bottom: 4.0),
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: Colors.deepOrangeAccent,
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            _stepper(
              title: 'weight',
              value: set.weight,
              increment: incrementWeight,
              decrement: decrementWeight,
            ),
            _stepper(
              title: 'reps',
              value: set.reps,
              increment: incrementReps,
              decrement: decrementReps,
            ),
          ],
        ),
      ),
    );
  }

  Widget _stepper(
      {String title, dynamic value, Function decrement, Function increment}) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(child: Text('$title')),
          Container(
            height: 30.0,
            child: Row(
              children: <Widget>[
                Container(
                  width: 30,
                  child: FlatButton(
                    onPressed: decrement,
                    child:
                        Center(child: Text('-', textAlign: TextAlign.center)),
                  ),
                ),
                Text('$value'),
                Container(
                  width: 30,
                  child: FlatButton(
                    onPressed: increment,
                    child:
                        Center(child: Text('+', textAlign: TextAlign.center)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
