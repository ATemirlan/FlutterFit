import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/dynamic_grid.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';

class FilterPage extends StatefulWidget {
  @override
  _FilterPageState createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  final FilterBloc bloc = FilterBloc();

  @override
  void initState() {
    super.initState();
    bloc.dispatch(FetchCategories());
    bloc.dispatch(FetchMuscles());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder(
      bloc: bloc,
      builder: (context, state) {
        return Scaffold(
          body: Container(
            decoration: CommonWidgets.decoration,
            child: SafeArea(
              child: Column(
                children: <Widget>[
                  Align(alignment: Alignment.topRight, child: _appBar()),
                  _body(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _appBar() {
    return IconButton(
      icon: Image.asset(
        Assets.close,
        color: Colors.white,
        width: 20,
        height: 20,
      ),
      onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
    );
  }

  Widget _body() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _categories(),
        _muscles(),
        Align(
          alignment: Alignment.bottomRight,
          child: _applyButton(),
        ),
      ],
    );
  }

  Widget _categories() {
    final categoryNames =
        bloc.currentState.categories.map((category) => category.name).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text('CATEGORY', style: Style.header()),
        ),
        DynamicGrid(strings: categoryNames),
      ],
    );
  }

  Widget _muscles() {
    final muscleNames =
        bloc.currentState.muscles.map((muscle) => muscle.name).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text('MUSCLES', style: Style.header()),
        ),
        DynamicGrid(strings: muscleNames),
      ],
    );
  }

  Widget _applyButton() {
    return GradientButton(
      text: 'Apply',
      onPressed: () {},
    );
  }
}
