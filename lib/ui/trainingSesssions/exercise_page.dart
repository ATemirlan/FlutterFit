import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/supproting/alert_controller.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/exercise_set_widget.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';
import 'package:flutter_picker/flutter_picker.dart';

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
  ScrollController scrollController = ScrollController();
  List<Target> targets;
  int segmentIndex = 0;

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
    final mainColor = isSelected ? Constants.purple : Colors.grey[300];

    final selected = FlatButton(
      onPressed: onPressed,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      color: Colors.white,
      child: Text(
        title,
        style: TextStyle(color: mainColor),
      ),
    );

    final unselected = OutlineButton(
      onPressed: onPressed,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      highlightedBorderColor: mainColor,
      color: Colors.grey[300],
      borderSide: BorderSide(color: mainColor),
      child: Text(
        title,
        style: TextStyle(color: mainColor),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(left: 2.0, right: 2.0),
      child: isSelected ? selected : unselected,
    );
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return BlocBuilder(
      bloc: bloc,
      builder: (context, state) {
        if (bloc.currentState.setAdded) {
          Timer(Duration(milliseconds: 100), () {
            scrollController.animateTo(
              scrollController.position.maxScrollExtent,
              duration: Duration(milliseconds: 200),
              curve: Curves.linear,
            );
          });
        }

        return GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
          child: Scaffold(
            body: CustomScrollView(
              controller: scrollController,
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
      pinned: true,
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
        preferredSize: Size(0.0, 61.0),
      ),
    );
  }

  Widget _body() {
    final segments = [_exercise(), _timeBased()];

    return SliverList(
      delegate: SliverChildListDelegate(
        [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CupertinoSegmentedControl(
                  pressedColor: Colors.purple[50],
                  borderColor: Constants.purple,
                  selectedColor: Constants.purple,
                  unselectedColor: Colors.white,
                  children: {0: Text('Exercise'), 1: Text('Time based')},
                  onValueChanged: (index) {
                    setState(() {
                      this.segmentIndex = index;
                    });
                  },
                  groupValue: segmentIndex,
                ),
                SizedBox(height: 8.0),
                Card(
                  elevation: 2.0,
                  child: segments[segmentIndex],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget setControlButton({String title, Function onTap, TextStyle style}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        child: Center(child: Text('$title', style: style)),
      ),
    );
  }

  Widget _exercise() {
    final cardWidth = SizeConfig.screenWidth - 40.0;

    final sets = bloc.currentState.exercise.sets.map((set) {
      final setIndex = bloc.currentState.exercise.sets.indexOf(set);
      return InkWell(
        onTap: () {
          AlertController.showExercisePicker(
            context: context,
            set: set,
            onConfirm: (reps, weight) =>
                bloc.dispatch(SetValuesChangedEvent(set, reps, weight)),
          );
        },
        child: Row(
          children: <Widget>[
            Container(
              width: cardWidth * 0.2,
              child: Center(
                  child: Text('Set ${setIndex + 1}', style: Style.bodyBlack())),
            ),
            Container(
              height: 60.0,
              width: cardWidth * 0.8,
              child: ExerciseSetWidget(set),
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
            height: 60.0,
            child: Row(
              children: <Widget>[
                Expanded(
                  child: setControlButton(
                    title: 'Remove',
                    style: TextStyle(fontSize: 16.0, color: Colors.red),
                    onTap: () {
                      if (bloc.currentState.exercise.sets.length > 0) {
                        bloc.dispatch(RemoveSetEvent(
                            bloc.currentState.exercise.sets.last));
                      }
                    },
                  ),
                ),
                VerticalSeparator(),
                Expanded(
                  child: setControlButton(
                    title: 'Add',
                    style: TextStyle(fontSize: 16.0, color: Colors.black),
                    onTap: () => bloc.dispatch(AddSetEvent()),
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
      height: 64.0,
      child: InkWell(
        onTap: () => AlertController.showTimeBasedPicker(
          context: context,
          selectedValue: bloc.currentState.exercise.duration ?? 10.0,
          onConfirm: (duration) =>
              bloc.dispatch(DurationChangedEvent(duration)),
        ),
        child: Center(
          child: Text('${bloc.currentState.exercise.duration} min'),
        ),
      ),
    );
  }
}
