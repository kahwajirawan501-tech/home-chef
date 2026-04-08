import 'package:home_chef/Model/Categories.dart';
import 'package:home_chef/Model/history_order.dart';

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
  String? appartment;
  String? description;
  bool? available;
 List< Addresses>? addresses;
  int ?depositThreshold;
  int ?depositPercentage;
  double ?averageRating;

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
        this.appartment,
        this.description,
        this.available,this.addresses,this.depositThreshold,this.depositPercentage,this.averageRating});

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
    appartment = json['appartment'];
    description = json['description'];
    available = json['available'];
    if (json['addresses'] != null) {
      addresses = <Addresses>[];
      json['addresses'].forEach((v) {
        addresses!.add(new Addresses.fromJson(v));
      });
    }
    depositThreshold=json['depositThreshold'];
    depositPercentage=json['depositPercentage'];

    averageRating = json['averageRating'] != null
        ? (json['averageRating'] is int
        ? (json['averageRating'] as int).toDouble()
        : (json['averageRating'] is double
        ? json['averageRating']
        : double.tryParse(json['averageRating'].toString())))
        : 0.0;
  }

}

