class UserModel {
  String? sId;
  String? fullName;
  String? password;
  String? email;
  String? role;
  bool? isVerify;
  String? createdAt;
  int? iV;
  String? refreshToken;
  List<Null>? categories;
  String? address;
  String? appartment;
  String? description;
  String? phoneNumber;
  String? profileImage;
  bool? available;
  String? fcmToken;

  UserModel(
      {this.sId,
        this.fullName,
        this.password,
        this.email,
        this.role,
        this.isVerify,
        this.createdAt,
        this.iV,
        this.refreshToken,
        this.categories,
        this.address,
        this.appartment,
        this.description,
        this.phoneNumber,
        this.profileImage,
        this.available,
        this.fcmToken});

  UserModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    password = json['password'];
    email = json['email'];
    role = json['role'];
    isVerify = json['isVerify'];
    createdAt = json['createdAt'];
    iV = json['__v'];
    refreshToken = json['refreshToken'];
    address = json['address'];
    appartment = json['appartment'];
    description = json['description'];
    phoneNumber = json['phoneNumber'];
    profileImage = json['profileImage'];
    available = json['available'];
    fcmToken = json['fcmToken'];
  }


}