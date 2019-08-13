import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/supproting/alert_controller.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';

class ExercisePage extends StatefulWidget {
  final Function(Activity exercise) onSave;
  Activity exercise;
  ExercisePage(this.exercise, this.onSave);

  @override
  _ExercisePageState createState() => _ExercisePageState();
}

class _ExercisePageState extends State<ExercisePage> {
  ExerciseBloc bloc = ExerciseBloc();
  TextEditingController textController;
  List<Target> targets;
  int index = 0;

  @override
  void initState() {
    bloc.dispatch(InitWithExercise(widget.exercise));

    targets = ExerciseTargets.values.map((val) {
      return Target(title: val.toString().split('.').last);
    }).toList();

    if (widget.exercise != null) {
      textController = TextEditingController(text: widget.exercise.title);
    }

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

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return BlocBuilder(
      bloc: bloc,
      builder: (context, state) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
          child: Scaffold(
            body: CustomScrollView(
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
      expandedHeight: 154.0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text('Add exercise', style: Style.title()),
          FlatButton(
            onPressed: () {
              if (bloc.currentState.exercise.title != null) {
                widget.onSave(bloc.currentState.exercise);
                Navigator.pop(context);
              } else {
                AlertController.showError(
                  context: context,
                  error: 'Exercise title cannot be empty',
                );
              }
            },
            child: Text('Save', style: Style.button()),
          )
        ],
      ),
      flexibleSpace: Container(decoration: CommonWidgets.decoration),
      bottom: PreferredSize(
        child: Column(
          children: <Widget>[
            Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text('Exercise title', style: Style.subTitle()),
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
                      textController.value =
                          textController.value.copyWith(text: text);
                      bloc.dispatch(TitleChangedEvent(text));
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
              child: Container(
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
                      onPressed: () =>
                          bloc.dispatch(TargetTapEvent(targets[index])),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
        preferredSize: Size(0.0, 0.0),
      ),
    );
  }

  Widget _body() {
    final segments = [_exercise(), _timeBased()];

    return SliverFillRemaining(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CupertinoSegmentedControl(
              children: {0: Text('Exercise'), 1: Text('Time based')},
              onValueChanged: (index) {
                setState(() {
                  this.index = index;
                });
              },
              groupValue: index,
            ),
            SizedBox(height: 8.0),
            Card(
              elevation: 2.0,
              child: segments[index],
            ),
          ],
        ),
      ),
    );
  }

  Widget setControlButton({String title, Function onTap, TextStyle style}) {
    return InkWell(
      onTap: () => onTap,
      child: Container(
        child: Center(child: Text('$title', style: style)),
      ),
    );
  }

  Widget _exercise() {
    final cardWidth = SizeConfig.screenWidth - 40.0;

    final sets = bloc.currentState.exercise.sets.map((set) {
      final repsController = TextEditingController(text: '${set.reps}');
      final weightController = TextEditingController(text: '${set.weight}');

      return Container(
        height: 44.0,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Container(
              width: cardWidth * 0.2,
              child: Center(
                  child: Text('Set ${index + 1}', style: Style.titleBlack())),
            ),
            Container(
              width: cardWidth * 0.4,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Container(
                    width: cardWidth * 0.4 - 26,
                    child: CupertinoTextField(
                      textAlign: TextAlign.center,
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.transparent)),
                      keyboardType:
                          TextInputType.numberWithOptions(decimal: false),
                      controller: repsController,
                      onChanged: (text) {
                        repsController.value =
                            repsController.value.copyWith(text: text);
                        bloc.dispatch(RepsChanged(set, int.parse(text)));
                      },
                    ),
                  ),
                  Text('reps', style: Style.subTitle()),
                ],
              ),
            ),
            Container(
              width: cardWidth * 0.4,
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: CupertinoTextField(
                      textAlign: TextAlign.center,
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.transparent)),
                      keyboardType:
                          TextInputType.numberWithOptions(decimal: true),
                      controller: weightController,

                      onChanged: (text) {
                        weightController.value =
                            weightController.value.copyWith(text: text);
                        bloc.dispatch(WeightChanged(set, double.parse(text)));
                      },
                    ),
                  ),
                  Text('kg', style: Style.subTitle()),
                ],
              ),
            ),
          ],
        ),
      );
    }).toList();

    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Column(children: sets),
          Separator(),
          Container(
            height: 44.0,
            child: Row(
              children: <Widget>[
                Expanded(
                  child: setControlButton(
                    title: 'Remove',
                    style: TextStyle(fontSize: 16.0, color: Colors.red),
                    onTap: () {},
                  ),
                ),
                VerticalSeparator(),
                Expanded(
                  child: setControlButton(
                    title: 'Add',
                    style: TextStyle(fontSize: 16.0, color: Colors.black),
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _timeBased() {
    return Container(
      child: Text('Time based'),
    );
  }

  Widget _bodyTemp() {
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
          Expanded(
            child: ListView.builder(
              key: Key('Sets'),
              scrollDirection: Axis.vertical,
              itemCount: bloc.currentState.exercise.sets.length + 1,
              itemBuilder: (context, index) {
                if (index == bloc.currentState.exercise.sets.length) {
                  ExerciseSet set = ExerciseSet(
                      reps: bloc.currentState.lastReps,
                      weight: bloc.currentState.lastWeight);
                  return AddSetComponent(
                    onTap: () => bloc.dispatch(SetAddedEvent(set)),
                  );
                } else {
                  ExerciseSet set = bloc.currentState.exercise.sets[index];
                  return Dismissible(
                    key: Key((set.weight + set.reps + index).toString()),
                    direction: DismissDirection.endToStart,
                    confirmDismiss: (_) async {
                      final res = await AlertController.showDecision(
                        context: context,
                        title: 'Remove set?',
                      );
                      if (res) bloc.dispatch(SetRemovedEvent(set));
                      return res;
                    },
                    child: SetComponent(
                      set: set,
                      incrementReps: () => bloc.dispatch(RepsChanged(set, 1)),
                      decrementReps: () => bloc.dispatch(RepsChanged(set, -1)),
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
  final ExerciseSet set;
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
