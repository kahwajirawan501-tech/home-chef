class ChefLoginModel {

  final String accessToken;
  final String refreshToken;
  final UserData user;

  ChefLoginModel({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  factory ChefLoginModel.fromJson(Map<String, dynamic> json) {
    return ChefLoginModel(
      accessToken: json['accessToken'],
      refreshToken: json['refreshToken'],
      user: UserData.fromJson(json['user']),
    );
  }
}

class UserData {
  final String id;
  final String fullName;
  final String email;
  final String role;
  final bool isVerify;

  UserData({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    required this.isVerify,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'],
      fullName: json['fullName'],
      email: json['email'],
      role: json['role'],
      isVerify: json['isVerify'],
    );
  }
}
