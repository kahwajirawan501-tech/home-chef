class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String profileImage;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.profileImage,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? '',
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      profileImage: json['profileImage'] ?? '',
    );
  }
}
