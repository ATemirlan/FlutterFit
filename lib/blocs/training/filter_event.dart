import 'package:meta/meta.dart';

@immutable
abstract class FilterEvent {}

class FetchCategories implements FilterEvent {}

class FetchMuscles implements FilterEvent {}
