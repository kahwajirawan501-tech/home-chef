import 'package:home_chef/chef/Model/AddressModel.dart';
import 'package:home_chef/chef/Model/DepositReceiverModel.dart';

class ChefModel {
  final String id;
  final String fullName;
  final String? password;
  final String email;
  final String role;
  final bool isVerify;
  final String? createdAt;
  final String? refreshToken;
  final String? profileImage;
  final List<String> categories;
  final String phoneNumber;
  final String description;
  final bool available;
  final String? fcmToken;
  final List<Address> addresses;
  final List<DepositReceiver> depositReceivers;
  final int depositThreshold;
  final int depositPercentage;

  ChefModel({
    required this.id,
    required this.fullName,
    this.password,
    required this.email,
    required this.role,
    required this.isVerify,
    this.createdAt,
    this.refreshToken,
    this.profileImage,
    required this.categories,
    required this.phoneNumber,
    required this.description,
    required this.available,
    this.fcmToken,
    required this.addresses,
    required this.depositReceivers,
    required this.depositThreshold,
    required this.depositPercentage,
  });

  factory ChefModel.fromJson(Map<String, dynamic> json) {
    return ChefModel(
      id: json['_id'] ?? '',
      fullName: json['fullName'] ?? '',
      password: json['password'],
      email: json['email'] ?? '',
      role: json['role'] ?? '',
      isVerify: json['isVerify'] ?? false,
      createdAt: json['createdAt'],
      refreshToken: json['refreshToken'],
      profileImage: json['profileImage'],
      categories: List<String>.from(json['categories'] ?? []),
      phoneNumber: json['phoneNumber'] ?? '',
      description: json['description'] ?? '',
      available: json['available'] ?? false,
      fcmToken: json['fcmToken'],
      addresses: (json['addresses'] as List<dynamic>?)
          ?.map((e) => Address.fromJson(e))
          .toList() ??
          [],
      depositReceivers: (json['depositReceivers'] as List<dynamic>?)
          ?.map((e) => DepositReceiver.fromJson(e))
          .toList() ??
          [],
      depositThreshold: json['depositThreshold'] ?? 0,
      depositPercentage: json['depositPercentage'] ?? 0,
    );
  }
}
