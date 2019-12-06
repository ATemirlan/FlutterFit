class Category {
  final int pk;
  final String name;

  Category({this.pk, this.name});

  factory Category.fromJSON(Map<String, dynamic> json) {
    return Category(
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
}
