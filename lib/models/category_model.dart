class Category {
  final String categoryId;
  final String name;

  Category({
    required this.categoryId,
    required this.name,
  });

  // From JSON
  factory Category.fromJson(Map<String, dynamic> json, String id) {
    return Category(
      categoryId: id,
      name: json['name'] as String,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'categoryId': categoryId,
      'name': name,
    };
  }
}
