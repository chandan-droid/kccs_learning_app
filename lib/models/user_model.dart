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
  final String qualification;

  AppUser({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.createdAt,
    required this.isSubscribed,
    required this.isActive,
    required this.profilePicUrl,
    required this.qualification,
  });

  // From Firestore document
  factory AppUser.fromJson(Map<String, dynamic> json, String id) {
    return AppUser(
      userId: id,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profilePicUrl: json['profilePicUrl'] ?? '',
      createdAt: (json['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isSubscribed: json['isSubscribed'] ?? false,
      isActive: json['isActive'] ?? true,
      qualification: json['qualification'] ?? '',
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
      'qualification': qualification,
    };
  }
}
