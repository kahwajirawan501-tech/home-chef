class MealsByCategoriesModel {
  String? sId;
  CategoryId? categoryId;
  ChefId? chefId;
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


  MealsByCategoriesModel(
      {this.sId,
        this.categoryId,
        this.chefId,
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
        });

  MealsByCategoriesModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    categoryId = json['categoryId'] != null
        ? new CategoryId.fromJson(json['categoryId'])
        : null;
    chefId =
    json['chefId'] != null ? new ChefId.fromJson(json['chefId']) : null;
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

  }

}

class CategoryId {
  String? sId;
  String? name;
  int? iV;

  CategoryId({this.sId, this.name, this.iV});

  CategoryId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    iV = json['__v'];
  }


}

class ChefId {
  String? sId;
  String? fullName;
  String? password;
  String? email;
  String? role;
  bool? isVerify;
  String? createdAt;
  int? iV;
  String? refreshToken;
  String? profileImage;
  List<String>? categories;
  String? phoneNumber;
  String? description;
  bool? available;
  String? fcmToken;
  int ?depositThreshold;
  int?depositPercentage;

  ChefId(
      {this.sId,
        this.fullName,
        this.password,
        this.email,
        this.role,
        this.isVerify,
        this.createdAt,
        this.iV,
        this.refreshToken,
        this.profileImage,
        this.categories,
        this.phoneNumber,
        this.description,
        this.available,
        this.fcmToken,
        this.depositThreshold,
        this.depositPercentage
   });

  ChefId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    password = json['password'];
    email = json['email'];
    role = json['role'];
    isVerify = json['isVerify'];
    createdAt = json['createdAt'];
    iV = json['__v'];
    refreshToken = json['refreshToken'];
    profileImage = json['profileImage'];
    categories = json['categories'].cast<String>();
    phoneNumber = json['phoneNumber'];
    description = json['description'];
    available = json['available'];
    fcmToken = json['fcmToken'];
    depositThreshold = json['depositThreshold'];
    depositPercentage=json['depositPercentage'];


  }


}