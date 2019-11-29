class Muscle {
  final int pk;
  final String name;

  Muscle({this.pk, this.name});

  factory Muscle.fromMuscleJSON(Map<String, dynamic> json) {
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