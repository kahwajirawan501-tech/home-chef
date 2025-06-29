class Orderdelivery {
  String? sId;
  User? user;
  dynamic deliveryPerson;
  List<Items>? items;
  String? addressId;
  String? status;
  Address?address;
  String? type;
  String? deliveryMethod;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Orderdelivery({
    this.sId,
    this.user,
    this.deliveryPerson,
    this.items,
    this.addressId,
    this.status,
    this.type,
    this.deliveryMethod,
    this.createdAt,
    this.updatedAt,
    this.address,
    this.iV,
  });

  factory Orderdelivery.fromJson(Map<String, dynamic> json) => Orderdelivery(
    sId: json['_id'],
    user: json['user'] != null ? User.fromJson(json['user']) : null,
    deliveryPerson: json['deliveryPerson'],
    items: json['items'] != null
        ? List<Items>.from(json['items'].map((v) => Items.fromJson(v)))
        : [],
    addressId: json['addressId'],
    status: json['status'],
    type: json['type'],
    deliveryMethod: json['deliveryMethod'],
    createdAt: json['createdAt'],
    updatedAt: json['updatedAt'],
    address: json['address'] != null ? Address.fromJson(json['address']) : null,
    iV: json['__v'],
  );

  Map<String, dynamic> toJson() => {
    '_id': sId,
    'user': user?.toJson(),
    'deliveryPerson': deliveryPerson,
    'items': items?.map((v) => v.toJson()).toList(),
    'addressId': addressId,
    'status': status,
    'type': type,
    'deliveryMethod': deliveryMethod,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    '__v': iV,
  };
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
  List<dynamic>? categories;
  String? description;
  String? phoneNumber;
  String? profileImage;
  bool? available;
  String? fcmToken;
  List<Addresses>? addresses;

  User({
    this.sId,
    this.fullName,
    this.password,
    this.email,
    this.role,
    this.isVerify,
    this.createdAt,
    this.iV,
    this.refreshToken,
    this.categories,
    this.description,
    this.phoneNumber,
    this.profileImage,
    this.available,
    this.fcmToken,
    this.addresses,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    sId: json['_id'],
    fullName: json['fullName'],
    password: json['password'],
    email: json['email'],
    role: json['role'],
    isVerify: json['isVerify'],
    createdAt: json['createdAt'],
    iV: json['__v'],
    refreshToken: json['refreshToken'],
    categories: json['categories'] ?? [],
    description: json['description'],
    phoneNumber: json['phoneNumber'],
    profileImage: json['profileImage'],
    available: json['available'],
    fcmToken: json['fcmToken'],
    addresses: json['addresses'] != null
        ? List<Addresses>.from(json['addresses'].map((v) => Addresses.fromJson(v)))
        : [],
  );

  Map<String, dynamic> toJson() => {
    '_id': sId,
    'fullName': fullName,
    'password': password,
    'email': email,
    'role': role,
    'isVerify': isVerify,
    'createdAt': createdAt,
    '__v': iV,
    'refreshToken': refreshToken,
    'categories': categories,
    'description': description,
    'phoneNumber': phoneNumber,
    'profileImage': profileImage,
    'available': available,
    'fcmToken': fcmToken,
    'addresses': addresses?.map((v) => v.toJson()).toList(),
  };
}

class Addresses {
  String? sId;
  double? lat;
  double? lng;
  String? appartment;
  String? labelAs;

  Addresses({
    this.sId,
    this.lat,
    this.lng,
    this.appartment,
    this.labelAs,
  });

  factory Addresses.fromJson(Map<String, dynamic> json) => Addresses(
    sId: json['_id'],
    lat: (json['lat'] as num?)?.toDouble(),
    lng: (json['lng'] as num?)?.toDouble(),
    appartment: json['appartment'],
    labelAs: json['labelAs'],
  );

  Map<String, dynamic> toJson() => {
    '_id': sId,
    'lat': lat,
    'lng': lng,
    'appartment': appartment,
    'labelAs': labelAs,
  };
}

class Items {
  String? sId;
  Meal? meal;
  int? quantity;
  dynamic note;
  int? iV;

  Items({
    this.sId,
    this.meal,
    this.quantity,
    this.note,
    this.iV,
  });

  factory Items.fromJson(Map<String, dynamic> json) => Items(
    sId: json['_id'],
    meal: json['meal'] != null ? Meal.fromJson(json['meal']) : null,
    quantity: json['quantity'],
    note: json['note'],
    iV: json['__v'],
  );

  Map<String, dynamic> toJson() => {
    '_id': sId,
    'meal': meal?.toJson(),
    'quantity': quantity,
    'note': note,
    '__v': iV,
  };
}

class Meal {
  String? sId;
  String? categoryId;
  String? chefId;
  String? name;
  List<dynamic>? photos;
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

  Meal({
    this.sId,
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
    this.iV,
  });

  factory Meal.fromJson(Map<String, dynamic> json) => Meal(
    sId: json['_id'],
    categoryId: json['categoryId'],
    chefId: json['chefId'],
    name: json['name'],
    photos: json['photos'] ?? [],
    price: json['price'],
    pickUp: json['pickUp'],
    delivery: json['delivery'],
    direct: json['direct'],
    notdirect: json['notdirect'],
    ingredients: json['ingredients'],
    details: json['details'],
    createdAt: json['createdAt'],
    updatedAt: json['updatedAt'],
    iV: json['__v'],
  );

  Map<String, dynamic> toJson() => {
    '_id': sId,
    'categoryId': categoryId,
    'chefId': chefId,
    'name': name,
    'photos': photos,
    'price': price,
    'pickUp': pickUp,
    'delivery': delivery,
    'direct': direct,
    'notdirect': notdirect,
    'ingredients': ingredients,
    'details': details,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    '__v': iV,
  };
}
class Address {
  String? id;
  double? lat;
  double? lng;
  String? appartment;
  String? labelAs;


  Address({this.id, this.lat, this.lng, this.appartment, this.labelAs});
  factory Address.fromJson(Map<String, dynamic> json) => Address(
    id: json['_id'],
    lat: json['lat'] ,
    lng: json['lng'] ,
    appartment: json['appartment'],
    labelAs: json['labelAs'],
  );
}
