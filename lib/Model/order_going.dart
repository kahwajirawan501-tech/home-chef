class OrderGoing {
  String? sId;
  User? user;
  DeliveryPerson? deliveryPerson;
  List<Items>? items;
  String? addressId;
  String? date;
  String? time;
  String? status;
  String? type;
  String? deliveryMethod;
  String? createdAt;
  String? updatedAt;
  int? iV;
  Addresses? address;

  OrderGoing(
      {this.sId,
        this.user,
        this.deliveryPerson,
        this.items,
        this.addressId,
        this.date,
        this.time,
        this.status,
        this.type,
        this.deliveryMethod,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.address});

  OrderGoing.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    deliveryPerson = json['deliveryPerson'] != null
        ? new DeliveryPerson.fromJson(json['deliveryPerson'])
        : null;
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    addressId = json['addressId'];
    date = json['date'];
    time = json['time'];
    status = json['status'];
    type = json['type'];
    deliveryMethod = json['deliveryMethod'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    address = json['address'] != null
        ? new Addresses.fromJson(json['address'])
        : null;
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
        this.addresses});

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

}

class DeliveryPerson {
  String? sId;
  String? fullName;
  String? password;
  String? email;
  String? role;
  bool? isVerify;
  String? createdAt;
  int? iV;
  String? refreshToken;
  bool? available;
  List<Addresses>? addresses;
  String? fcmToken;
  String? phoneNumber;
  String? profileImage;
  DeliveryPerson(
      {this.sId,
        this.fullName,
        this.password,
        this.email,
        this.role,
        this.isVerify,
        this.createdAt,
        this.iV,
        this.refreshToken,
        this.available,
        this.addresses,
        this.fcmToken,
        this.phoneNumber,
        this.profileImage
      });

  DeliveryPerson.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    password = json['password'];
    email = json['email'];
    role = json['role'];
    isVerify = json['isVerify'];
    createdAt = json['createdAt'];
    iV = json['__v'];
    refreshToken = json['refreshToken'];
    available = json['available'];
    if (json['addresses'] != null) {
      addresses = <Addresses>[];
      json['addresses'].forEach((v) {
        addresses!.add(new Addresses.fromJson(v));
      });
    }
    fcmToken = json['fcmToken'];
    phoneNumber = json['phoneNumber'];
    profileImage = json['profileImage'];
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
    chefId = json['chefId'] != null ? ChefId.fromJson(json['chefId']) : null;
    name = json['name'];

    if (json['photos'] != null) {
      photos = List<String>.from(json['photos']);
    }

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
  List<Addresses>? addresses;

  ChefId(
      {this.sId,
        this.fullName,
        this.password,
        this.addresses,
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
    if (json['addresses'] != null) {
      addresses = <Addresses>[];
      json['addresses'].forEach((v) {
        addresses!.add(new Addresses.fromJson(v));
      });
    }
  }

}