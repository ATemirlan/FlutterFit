class Category {
  final int pk;
  final String name;

  Category({this.pk, this.name});

  factory Category.fromCategoryJSON(Map<String, dynamic> json) {
    return Category(
      pk: json['pk'],
      name: json['name'],
    );
  }

  factory Category.fromJSON(Map<String, dynamic> json) {
    return Category(
      pk: json['pk'],
      name: json['fields']['name'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'pk' : pk,
      'name' : name,
    };
  }
}