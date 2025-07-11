
class AcceptOrder {
  String? id;
  User? user;
  String? deliveryPerson;
  List<Item>? items;
  String? addressId;
  DateTime? date;
  String? time;
  String? status;
  String? type;
  String? deliveryMethod;
  String? createdAt;
  String? updatedAt;
  int? v;
  Address? address;

  AcceptOrder({
    this.id,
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
    this.v,
    this.address,
  });

  factory AcceptOrder.fromJson(Map<String, dynamic> json) => AcceptOrder(
    id: json["_id"],
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    deliveryPerson: json["deliveryPerson"],
    items: json["items"] == null ? [] : List<Item>.from(json["items"]!.map((x) => Item.fromJson(x))),
    addressId: json["addressId"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    time: json["time"],
    status: json["status"],
    type: json["type"],
    deliveryMethod: json["deliveryMethod"],
    createdAt : json['createdAt'],
    updatedAt : json['updatedAt'],
    v: json["__v"],
    address: json["address"] == null ? null : Address.fromJson(json["address"]),
  );

}

class Address {
  String? id;
  double? lat;
  double? lng;
  String? appartment;
  String? labelAs;

  Address({
    this.id,
    this.lat,
    this.lng,
    this.appartment,
    this.labelAs,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    id: json["_id"],
    lat: json["lat"]?.toDouble(),
    lng: json["lng"]?.toDouble(),
    appartment: json["appartment"],
    labelAs: json["labelAs"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "lat": lat,
    "lng": lng,
    "appartment": appartment,
    "labelAs": labelAs,
  };
}

class Item {
  String? id;
  Meal? meal;
  int? quantity;
  String? note;
  int? v;

  Item({
    this.id,
    this.meal,
    this.quantity,
    this.note,
    this.v,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
    id: json["_id"],
    meal: json["meal"] == null ? null : Meal.fromJson(json["meal"]),
    quantity: json["quantity"],
    note: json["note"]?.toString(),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "meal": meal?.toJson(),
    "quantity": quantity,
    "note": note,
    "__v": v,
  };
}

class Meal {
  String? id;
  String? categoryId;
  User? chefId;
  String? name;
  List<String>? photos;
  int? price;
  bool? pickUp;
  bool? delivery;
  bool? direct;
  bool? notdirect;
  String? ingredients;
  String? details;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Meal({
    this.id,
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
    this.v,
  });

  factory Meal.fromJson(Map<String, dynamic> json) => Meal(
    id: json["_id"],
    categoryId: json["categoryId"],
    chefId: json["chefId"] == null ? null : User.fromJson(json["chefId"]),
    name: json["name"],
    photos: json["photos"] == null ? [] : List<String>.from(json["photos"]!.map((x) => x.toString())),
    price: json["price"],
    pickUp: json["pickUp"],
    delivery: json["delivery"],
    direct: json["direct"],
    notdirect: json["notdirect"],
    ingredients: json["ingredients"],
    details: json["details"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "categoryId": categoryId,
    "chefId": chefId?.toJson(),
    "name": name,
    "photos": photos == null ? [] : List<dynamic>.from(photos!.map((x) => x)),
    "price": price,
    "pickUp": pickUp,
    "delivery": delivery,
    "direct": direct,
    "notdirect": notdirect,
    "ingredients": ingredients,
    "details": details,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}

class User {
  String? id;
  String? fullName;
  String? email;
  String? role;
  bool? isVerify;
  DateTime? createdAt;
  int? v;
  String? profileImage;
  List<String>? categories;
  String? phoneNumber;
  String? description;
  bool? available;
  List<Address>? addresses;

  User({
    this.id,
    this.fullName,
    this.email,
    this.role,
    this.isVerify,
    this.createdAt,
    this.v,
    this.profileImage,
    this.categories,
    this.phoneNumber,
    this.description,
    this.available,
    this.addresses,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["_id"],
    fullName: json["fullName"],
    email: json["email"],
    role: json["role"],
    isVerify: json["isVerify"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    v: json["__v"],
    profileImage: json["profileImage"],
    categories: json["categories"] == null ? [] : List<String>.from(json["categories"]!.map((x) => x)),
    phoneNumber: json["phoneNumber"],
    description: json["description"],
    available: json["available"],
    addresses: json["addresses"] == null ? [] : List<Address>.from(json["addresses"]!.map((x) => Address.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "fullName": fullName,
    "email": email,
    "role": role,
    "isVerify": isVerify,
    "createdAt": createdAt?.toIso8601String(),
    "__v": v,
    "profileImage": profileImage,
    "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x)),
    "phoneNumber": phoneNumber,
    "description": description,
    "available": available,
    "addresses": addresses == null ? [] : List<dynamic>.from(addresses!.map((x) => x.toJson())),
  };
}
