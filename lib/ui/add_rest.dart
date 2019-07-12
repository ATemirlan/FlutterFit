import 'package:flutter/material.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';

class AddRest extends StatefulWidget {
  final TrainingSessionBloc bloc;
  AddRest(this.bloc);

  @override
  _AddRestState createState() => _AddRestState();
}

class _AddRestState extends State<AddRest> {
  double rest;

  @override
  void initState() {
    rest = 60;
    super.initState();
  }

  void _increment() {
    setState(() {
      rest += 10;
    });
  }

  void _decrement() {
    setState(() {
      rest -= 10;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0.0,
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            Text('How much?'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                FlatButton(onPressed: _decrement, child: Text('-')),
                Text('$rest'),
                FlatButton(onPressed: _increment, child: Text('+')),
              ],
            ),
            FlatButton(
                onPressed: () {
                  widget.bloc.dispatch(AddActivityEvent(Rest(rest)));
                  Navigator.pop(context);
                },
                child: Text('add')),
          ],
        ),
      ),
    );
  }
}
