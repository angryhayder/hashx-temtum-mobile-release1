class CategoryModel {
  final int id;
  final String label;

  CategoryModel({
    required this.id,
    required this.label,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      label: json['name'],
      id: json['id'],
    );
  }
}
