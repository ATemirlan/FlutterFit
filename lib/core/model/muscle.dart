import 'model.dart';

class Muscle implements FilterEntity {
  final int pk;
  final String name;

  Muscle({this.pk, this.name});

  factory Muscle.fromJSON(Map<String, dynamic> json) {
    return Muscle(
      pk: json['pk'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'pk': pk,
      'name': name,
    };
  }

  @override
  bool get stringify => true;

  @override
  List get props => [pk, name];
}
