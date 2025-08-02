class AddMealModel {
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
  final String createdAt;
  final String updatedAt;
  final int v;

  AddMealModel({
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
    required this.v,
  });

  factory AddMealModel.fromJson(Map<String, dynamic> json) {
    return AddMealModel(
      id: json['_id'],
      categoryId: json['categoryId'],
      chefId: json['chefId'],
      name: json['name'],
      photos: List<String>.from(json['photos']),
      price: json['price'],
      pickUp: json['pickUp'],
      delivery: json['delivery'],
      direct: json['direct'],
      notDirect: json['notdirect'], // لاحظ: small "d"
      ingredients: json['ingredients'],
      details: json['details'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
    );
  }
}
