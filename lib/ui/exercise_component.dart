import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/blocs/bloc.dart';

class ExerciseComponent extends StatefulWidget {
  final TrainingSessionBloc bloc;
  Exercise exercise;
  ExerciseComponent(this.bloc, this.exercise);

  @override
  _ExerciseComponentState createState() => _ExerciseComponentState();
}

class _ExerciseComponentState extends State<ExerciseComponent> {
  TextEditingController controller;
  bool isNewExercise = false;
  double lastWeight = 50;
  int lastReps = 8;
  Exercise exercise;

  @override
  void initState() {
    if (widget.exercise == null) {
      isNewExercise = true;
      exercise = Exercise(targets: [], sets: [], title: 'title');
    } else {
      exercise = widget.exercise;
    }

    controller = TextEditingController(text: 'title');
    super.initState();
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
    if (index == exercise.sets.length - 1) {
      lastWeight = set.weight;
      lastReps = set.reps;
    }
  }

  @override
  Widget build(BuildContext context) {
    final targets = ExerciseTargets.values.map((val) {
      return ExerciseTarget(id: null, title: val.toString().split('.').last);
    }).toList();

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
            onChanged: (text) {
              exercise.title = text;
            },
          ),
        ),
        actions: <Widget>[
          IconButton(
            icon: Icon(CupertinoIcons.check_mark),
            onPressed: () {
              if (isNewExercise) {
                widget.bloc.dispatch(AddActivityEvent(exercise));
              } else {
                widget.bloc.dispatch(ReplaceActivityEvent(exercise));
              }

              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Container(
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
                scrollDirection: Axis.horizontal,
                itemCount: targets.length,
                itemBuilder: (context, index) {
                  final isSelected = exercise.targets.length > 0 &&
                      exercise.targets.contains(targets[index]);
                  return targetTile(
                    title: targets[index].title,
                    isSelected: isSelected,
                    onPressed: () {
                      setState(() {
                        if (exercise.targets.contains(targets[index]))
                          exercise.targets.remove(targets[index]);
                        else
                          exercise.targets.add(targets[index]);
                      });
                    }
                  );
                },
              ),
            ),
            SizedBox(height: 8.0),
            Expanded(
              child: BlocBuilder(
                bloc: widget.bloc,
                builder: (context, state) {
                  return ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: exercise.sets.length + 1,
                    itemBuilder: (context, index) {
                      if (index == exercise.sets.length) {
                        ExerciseSet set =
                            RepsSet(reps: lastReps, weight: lastWeight);
                        return AddSetComponent(() {
                          setState(() {
                            exercise.sets.add(set);
                          });
                        });
                      } else {
                        RepsSet set = exercise.sets[index];
                        return Dismissible(
                          key: Key((set.weight + set.reps + index).toString()),
                          direction: DismissDirection.endToStart,
                          confirmDismiss: (_) async {
                            setState(() {
                              exercise.sets.remove(set);
                            });
                            return true;
                          },
                          child: SetComponent(
                            set: set,
                            incrementReps: () {
                              setState(() {
                                set.reps += 1;
                                updateLastValues(set, index);
                              });
                            },
                            decrementReps: () {
                              setState(() {
                                set.reps -= 1;
                                updateLastValues(set, index);
                              });
                            },
                            incrementWeight: () {
                              setState(() {
                                set.weight += 10;
                                updateLastValues(set, index);
                              });
                            },
                            decrementWeight: () {
                              setState(() {
                                set.weight -= 10;
                                updateLastValues(set, index);
                              });
                            },
                          ),
                        );
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AddSetComponent extends StatelessWidget {
  final Function onTap;
  AddSetComponent(this.onTap);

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
