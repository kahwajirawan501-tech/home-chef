class MealModel {
  final String id;
  final String categoryId;
  final String chefId;
  final String name;
  final List<String> photos;
  final int price;
  final bool pickUp;
  final bool delivery;
  final bool direct;
  final bool notDirect;
  final String ingredients;
  final String details;
  final DateTime createdAt;
  final DateTime updatedAt;

  MealModel({
    required this.id,
    required this.categoryId,
    required this.chefId,
    required this.name,
    required this.photos,
    required this.price,
    required this.pickUp,
    required this.delivery,
    required this.direct,
    required this.notDirect,
    required this.ingredients,
    required this.details,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['_id'] ?? '',
      categoryId: json['categoryId'] ?? '',
      chefId: json['chefId'] ?? '',
      name: json['name'] ?? '',
      photos: List<String>.from(json['photos'] ?? []),
      price: json['price'] ?? 0,
      pickUp: json['pickUp'] ?? false,
      delivery: json['delivery'] ?? false,
      direct: json['direct'] ?? false,
      notDirect: json['notdirect'] ?? false,
      ingredients: json['ingredients'] ?? '',
      details: json['details'] ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
    );
  }
}
