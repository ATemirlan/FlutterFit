import 'package:reactive/model/filter_entity.dart';

class Muscle implements FilterEntity {
  int pk;
  String name;

  Muscle({this.pk, this.name});

  factory Muscle.fromJSON(Map<String, dynamic> json) {
    return Muscle(
      pk: json['pk'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'pk' : pk,
      'name' : name,
    };
  }
}