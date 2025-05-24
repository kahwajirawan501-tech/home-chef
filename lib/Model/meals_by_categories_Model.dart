class MealsByCategoriesModel {
  String? sId;
  String? categoryId;
  String? name;
  List<String>? photos;
  int? price;
  bool? pickUp;
  bool? delivery;
  bool? direct;
  bool? notdirect;
  String? ingredients;
  String? details;
  String? createdAt;
  String? updatedAt;
  int? iV;

  MealsByCategoriesModel(
      {this.sId,
        this.categoryId,
        this.name,
        this.photos,
        this.price,
        this.pickUp,
        this.delivery,
        this.direct,
        this.notdirect,
        this.ingredients,
        this.details,
        this.createdAt,
        this.updatedAt,
        this.iV});

  MealsByCategoriesModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    categoryId = json['categoryId'];
    name = json['name'];
    photos = json['photos'].cast<String>();
    price = json['price'];
    pickUp = json['pickUp'];
    delivery = json['delivery'];
    direct = json['direct'];
    notdirect = json['notdirect'];
    ingredients = json['ingredients'];
    details = json['details'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['categoryId'] = this.categoryId;
    data['name'] = this.name;
    data['photos'] = this.photos;
    data['price'] = this.price;
    data['pickUp'] = this.pickUp;
    data['delivery'] = this.delivery;
    data['direct'] = this.direct;
    data['notdirect'] = this.notdirect;
    data['ingredients'] = this.ingredients;
    data['details'] = this.details;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}