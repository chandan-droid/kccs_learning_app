import 'package:cloud_firestore/cloud_firestore.dart';

class AppUser {
  final String userId;
  final String name;
  final String email;
  final String phone;
  final DateTime createdAt;
  final bool isSubscribed;
  final bool isActive;
  final String profilePicUrl;

  AppUser({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.createdAt,
    required this.isSubscribed,
    required this.isActive,
    required this.profilePicUrl,
  });

  // From Firestore document
  factory AppUser.fromJson(Map<String, dynamic> json, String id) {
    return AppUser(
      userId: id,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      createdAt: (json['createdAt'] as Timestamp).toDate(),
      isSubscribed: json['isSubscribed'] as bool,
      isActive: json['isActive'] as bool,
      profilePicUrl: json['profilePicUrl'] as String,
    );
  }

  // To Firestore document
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'createdAt': createdAt,
      'isSubscribed': isSubscribed,
      'isActive': isActive,
      'profilePicUrl': profilePicUrl,
    };
  }
}
