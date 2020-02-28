import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/core/model/model.dart';
import 'package:reactive/core/supproting/constsants.dart';
import 'package:reactive/scenes/filter/bloc/filter_barrel.dart';
import 'package:reactive/core/widgets/dynamic_grid.dart';
import 'package:reactive/core/widgets/themes.dart';
import 'package:reactive/core/widgets/widget.dart';

class FilterPage extends StatefulWidget {
  final Function(Category category, List<Muscle> muscles) onApply;
  FilterPage(this.onApply);

  @override
  _FilterPageState createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  FilterBloc _bloc;

  List<Muscle> _muscles = [];
  List<Category> _categories = [];

  List<Muscle> _selectedMuscles = [];
  Category _selectedCategory;

  @override
  void initState() {
    super.initState();
    _bloc = FilterBloc()
      ..fetchMuscles()
      ..fetchCategories();
  }

  @override
  void dispose() {
    super.dispose();
    _bloc.close();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: CommonWidgets.decoration,
        child: CustomScrollView(
          physics: NeverScrollableScrollPhysics(),
          slivers: <Widget>[
            _appBar(),
            _body(),
          ],
        ),
      ),
    );
  }

  Widget _appBar() {
    return SliverAppBar(
      pinned: true,
      backgroundColor: Colors.transparent,
      leading: Container(),
      actions: <Widget>[
        IconButton(
          icon: Image.asset(
            Assets.close,
            color: Colors.white,
            width: 20,
            height: 20,
          ),
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
        )
      ],
    );
  }

  Widget _body() {
    return BlocBuilder(
      bloc: _bloc,
      builder: (context, state) {
        if (state is MusclesFetched) _muscles = state.muscles;
        if (state is CategoriesFetched) _categories = state.categories;
        if (state is FilterChanged) {
          _selectedCategory = state.category;
          _selectedMuscles = state.muscles;
        }

        return SliverFillRemaining(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                _categoriesWidget(),
                SizedBox(height: 8.0),
                _musclesWidget(),
                SizedBox(height: 16.0),
                _applyButton(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _categoriesWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text('CATEGORY', style: Style.header()),
        ),
        DynamicGrid.filterGrid(
          entities: _categories,
          selectedEntities: [_selectedCategory],
          onTap: (category) => _bloc.selectCategory(category),
        ),
      ],
    );
  }

  Widget _musclesWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text('MUSCLES', style: Style.header()),
        ),
        DynamicGrid.filterGrid(
          entities: _muscles,
          selectedEntities: _selectedMuscles,
          onTap: (muscle) => _bloc.selectMuscle(muscle),
        ),
      ],
    );
  }

  Widget _applyButton() {
    final width = MediaQuery.of(context).size.width / 2.5;
    return Container(
      height: 60,
      width: width,
      decoration: CommonWidgets.decoration,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            widget.onApply(_selectedCategory, _selectedMuscles);
            Navigator.of(context).pop();
          },
          child: Center(
            child: Text('Apply', style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
