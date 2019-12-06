import 'dart:async';
import 'dart:math';
import 'package:bloc/bloc.dart';
import 'package:reactive/api_client/api_client.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  @override
  FilterState get initialState => FilterState.initial();

  @override
  Stream<FilterState> mapEventToState(
    FilterEvent event,
  ) async* {
    if (event is FetchCategories) {
      final categories = await _fetchCategories();
      yield currentState.copyWith(categories: categories);
    } else if (event is FetchMuscles) {
      final muscles = await _fetchMuscles();
      yield currentState.copyWith(muscles: muscles);
    }
  }

  Future<List<Category>> _fetchCategories() async {
    final categories = await ApiClient.getCategories();
    return categories;
  }

  Future<List<Muscle>> _fetchMuscles() async {
    final muscles = await ApiClient.getMuscles();
    return muscles;
  }
}
