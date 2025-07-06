import 'package:cloud_firestore/cloud_firestore.dart';

class Subject {
  final String subjectId;
  final String title;
  final String language;
  final String thumbnailUrl;
  final DateTime createdAt;

  Subject({
    required this.subjectId,
    required this.title,
    required this.language,
    required this.thumbnailUrl,
    required this.createdAt,
  });

  // JSON serialization
  factory Subject.fromJson(Map<String, dynamic> json, String id) {
    return Subject(
      subjectId: id,
      title: json['title'] as String,
      language: json['language'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      createdAt: (json['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subjectId': subjectId,
      'title': title,
      'language': language,
      'thumbnailUrl': thumbnailUrl,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
