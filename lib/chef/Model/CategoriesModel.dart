class CategoryModel {
  final String id;
  final String chefId;
  final String name;

  CategoryModel({
    required this.id,
    required this.chefId,
    required this.name,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id'] as String? ?? '',
      chefId: json['chefId'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );
  }

}
