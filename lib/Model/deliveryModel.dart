class DeliveryModel {
  String? sId;
  String? fullName;
  String? password;
  String? email;
  String? role;
  bool? isVerify;
  List<Null>? categories;
  String? createdAt;
  int? iV;
  String? refreshToken;
  bool? available;
  String? phoneNumber;
  String? profileImage;
  DeliveryModel(
      {this.sId,
        this.fullName,
        this.password,
        this.email,
        this.role,
        this.isVerify,
        this.categories,
        this.createdAt,
        this.iV,
        this.phoneNumber,
        this.profileImage,
        this.refreshToken,
        this.available});

  DeliveryModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    password = json['password'];
    email = json['email'];
    role = json['role'];
    isVerify = json['isVerify'];
    phoneNumber = json['phoneNumber'];
    profileImage = json['profileImage'];
    createdAt = json['createdAt'];
    iV = json['__v'];
    refreshToken = json['refreshToken'];
    available = json['available'];
  }


}