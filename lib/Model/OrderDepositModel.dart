class OrderForDepositModel {
  String? sId;
  User? user;
  List<Items>? items;
  String? addressId;
  String? status;
  String? type;
  String? deliveryMethod;
  bool? hiddenFromDelivery;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String ?rejectionReason;
  OrderForDepositModel(
      {this.sId,
        this.user,
        this.items,
        this.addressId,
        this.status,
        this.type,
        this.deliveryMethod,
        this.hiddenFromDelivery,
        this.createdAt,
        this.updatedAt,
        this.rejectionReason,
        this.iV,
       });

  OrderForDepositModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    addressId = json['addressId'];
    status = json['status'];
    type = json['type'];
    deliveryMethod = json['deliveryMethod'];
    hiddenFromDelivery = json['hiddenFromDelivery'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    rejectionReason=json['rejectionReason'];
    iV = json['__v'];

  }

}

class User {
  String? sId;
  String? fullName;
  String? password;
  String? email;
  String? role;
  bool? isVerify;
  String? createdAt;
  int? iV;
  String? refreshToken;
  String? description;
  String? phoneNumber;
  String? profileImage;
  bool? available;
  String? fcmToken;
  List<Addresses>? addresses;


  User(
      {this.sId,
        this.fullName,
        this.password,
        this.email,
        this.role,
        this.isVerify,
        this.createdAt,
        this.iV,
        this.refreshToken,
        this.description,
        this.phoneNumber,
        this.profileImage,
        this.available,
        this.fcmToken,
        this.addresses,
  });

  User.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    password = json['password'];
    email = json['email'];
    role = json['role'];
    isVerify = json['isVerify'];
    createdAt = json['createdAt'];
    iV = json['__v'];
    refreshToken = json['refreshToken'];

    description = json['description'];
    phoneNumber = json['phoneNumber'];
    profileImage = json['profileImage'];
    available = json['available'];
    fcmToken = json['fcmToken'];
    if (json['addresses'] != null) {
      addresses = <Addresses>[];
      json['addresses'].forEach((v) {
        addresses!.add(new Addresses.fromJson(v));
      });
    }

  }

}

class Addresses {
  String? sId;
  double? lat;
  double? lng;
  String? appartment;
  String? labelAs;

  Addresses({this.sId, this.lat, this.lng, this.appartment, this.labelAs});

  Addresses.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    lat = json['lat'];
    lng = json['lng'];
    appartment = json['appartment'];
    labelAs = json['labelAs'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    data['appartment'] = this.appartment;
    data['labelAs'] = this.labelAs;
    return data;
  }
}



class Items {
  String? sId;
  Meal? meal;
  int? quantity;
  String? note;
  int? iV;

  Items({this.sId, this.meal, this.quantity, this.note, this.iV});

  Items.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    meal = json['meal'] != null ? new Meal.fromJson(json['meal']) : null;
    quantity = json['quantity'];
    note = json['note'];
    iV = json['__v'];
  }

}

class Meal {
  String? sId;
  String? categoryId;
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
  int? iV;

  Meal(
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
        this.iV});

  Meal.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    categoryId = json['categoryId'];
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
    iV = json['__v'];
  }

}

class ChefId {
  String? sId;
  int?depositPercentage;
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

  List<Addresses>? addresses;
  List<DepositReceivers>? depositReceivers;
  int? depositThreshold;

  ChefId(
      {this.sId,
        this.fullName,
        this.depositPercentage,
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
        this.addresses,
        this.depositReceivers,
        this.depositThreshold});

  ChefId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    depositPercentage=json['depositPercentage'];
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
    if (json['addresses'] != null) {
      addresses = <Addresses>[];
      json['addresses'].forEach((v) {
        addresses!.add(new Addresses.fromJson(v));
      });
    }
    if (json['depositReceivers'] != null) {
      depositReceivers = <DepositReceivers>[];
      json['depositReceivers'].forEach((v) {
        depositReceivers!.add(new DepositReceivers.fromJson(v));
      });
    }
    depositThreshold = json['depositThreshold'];
  }

}

class DepositReceivers {
  String? fullName;
  String? method;
  String?contactNumber;
  String? sId;

  DepositReceivers({this.fullName, this.method, this.sId,this.contactNumber});

  DepositReceivers.fromJson(Map<String, dynamic> json) {
    fullName = json['fullName'];
    method = json['method'];
    sId = json['_id'];
    contactNumber=json['contactNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['fullName'] = this.fullName;
    data['method'] = this.method;
    data['_id'] = this.sId;
    return data;
  }
}