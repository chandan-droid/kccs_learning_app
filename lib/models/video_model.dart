import 'package:cloud_firestore/cloud_firestore.dart';

class Video {
  final String videoId;
  final String chapterId;
  final String subjectId;
  final String title;
  final String description;
  final String videoUrl;
  final String thumbnailUrl;
  final bool isPaid;
  final DateTime uploadedAt;
  final List<String> tags;

  Video({
    required this.videoId,
    required this.chapterId,
    required this.subjectId,
    required this.title,
    required this.description,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.isPaid,
    required this.uploadedAt,
    required this.tags,
  });

  // From JSON
  factory Video.fromJson(Map<String, dynamic> json, String id) {
    return Video(
      videoId: id,
      chapterId: json['chapterId'] as String,
      subjectId: json['subjectId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      videoUrl: json['videoUrl'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      isPaid: json['isPaid'] as bool,
      uploadedAt: (json['createdAt'] as Timestamp).toDate(),
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'videoId': videoId,
      'chapterId': chapterId,
      'subjectId': subjectId,
      'title': title,
      'description': description,
      'videoUrl': videoUrl,
      'thumbnailUrl': thumbnailUrl,
      'isPaid': isPaid,
      'uploadedAt': uploadedAt.toIso8601String(),
      'tags': tags,
    };
  }
}
