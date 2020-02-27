
import 'package:equatable/equatable.dart';

abstract class FilterEntity extends Equatable {
  final int pk;
  final String name;

  FilterEntity(this.pk, this.name);
}