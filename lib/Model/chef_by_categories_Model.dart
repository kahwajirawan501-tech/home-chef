class ChefByCategoriesModel {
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
  List<Categories>? categories;
  String? phoneNumber;
  String? address;
  String? appartment;
  String? description;
  bool? available;

  ChefByCategoriesModel(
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
        this.address,
        this.appartment,
        this.description,
        this.available});

  ChefByCategoriesModel.fromJson(Map<String, dynamic> json) {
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
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(new Categories.fromJson(v));
      });
    }
    phoneNumber = json['phoneNumber'];
    address = json['address'];
    appartment = json['appartment'];
    description = json['description'];
    available = json['available'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['fullName'] = this.fullName;
    data['password'] = this.password;
    data['email'] = this.email;
    data['role'] = this.role;
    data['isVerify'] = this.isVerify;
    data['createdAt'] = this.createdAt;
    data['__v'] = this.iV;
    data['refreshToken'] = this.refreshToken;
    data['profileImage'] = this.profileImage;
    if (this.categories != null) {
      data['categories'] = this.categories!.map((v) => v.toJson()).toList();
    }
    data['phoneNumber'] = this.phoneNumber;
    data['address'] = this.address;
    data['appartment'] = this.appartment;
    data['description'] = this.description;
    data['available'] = this.available;
    return data;
  }
}

class Categories {
  String? sId;
  String? name;

  Categories({this.sId, this.name});

  Categories.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    return data;
  }
}