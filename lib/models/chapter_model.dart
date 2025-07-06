import 'package:cloud_firestore/cloud_firestore.dart';

class Chapter {
  final String chapterId;
  final String subjectId;
  final String title;
  final String description;
  final DateTime createdAt;

  Chapter({
    required this.chapterId,
    required this.subjectId,
    required this.title,
    required this.description,
    required this.createdAt,
  });

  // From JSON
  factory Chapter.fromJson(Map<String, dynamic> json, String id) {
    return Chapter(
      chapterId: id,
      subjectId: json['subjectId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      createdAt: (json['createdAt'] as Timestamp).toDate(),
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'chapterId': chapterId,
      'subjectId': subjectId,
      'title': title,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
