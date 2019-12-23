import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/ui/widgets/dynamic_grid.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';

class FilterPage extends StatefulWidget {
  final Function(Category category, List<Muscle> muscles) onApply;
  FilterPage(this.onApply);

  @override
  _FilterPageState createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  final FilterBloc bloc = FilterBloc();

  @override
  void initState() {
    super.initState();
    bloc.fetchCategories();
    bloc.fetchMuscles();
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
<<<<<<< HEAD
    return SliverFillRemaining(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          _categories(),
          SizedBox(height: 8.0),
          _muscles(),
          SizedBox(height: 16.0),
          _applyButton(),
        ],
      ),
=======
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
>>>>>>> 8945a0e2c2adf0d014359395fa0af9c3613b2b15
    );
  }

  Widget _categories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text('CATEGORY', style: Style.header()),
        ),
        DynamicGrid(
          entities: bloc.currentState.categories,
          selectedEntities: [bloc.currentState.selectedCategory],
          onTap: (category) => bloc.selectCategory(category),
        ),
      ],
    );
  }

  Widget _muscles() {
<<<<<<< HEAD
=======
    final muscleNames =
        bloc.currentState.muscles.map((muscle) => muscle.name).toList();
>>>>>>> 8945a0e2c2adf0d014359395fa0af9c3613b2b15
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text('MUSCLES', style: Style.header()),
        ),
<<<<<<< HEAD
        DynamicGrid(
          entities: bloc.currentState.muscles,
          selectedEntities: bloc.currentState.selectedMuscles,
          onTap: (muscle) => bloc.selectMuscle(muscle),
        ),
=======
        DynamicGrid(strings: muscleNames),
>>>>>>> 8945a0e2c2adf0d014359395fa0af9c3613b2b15
      ],
    );
  }

  Widget _applyButton() {
<<<<<<< HEAD
    final width = MediaQuery.of(context).size.width / 2.5;
    return Container(
      height: 60,
      width: width,
      decoration: CommonWidgets.decoration,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.of(context).pop();
            widget.onApply(
              bloc.currentState.selectedCategory,
              bloc.currentState.selectedMuscles,
            );
          },
          child: Center(
            child: Text('Apply', style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
=======
    return GradientButton(
      text: 'Apply',
      onPressed: () {},
>>>>>>> 8945a0e2c2adf0d014359395fa0af9c3613b2b15
    );
  }
}
