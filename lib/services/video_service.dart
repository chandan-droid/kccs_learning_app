// services/video_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/video_model.dart';

class VideoService {
  final CollectionReference videosRef = FirebaseFirestore.instance.collection('videos');
  // Get all videos
  Future<List<Video>> getAllVideos() async {
    final snapshot = await videosRef.get();
    return snapshot.docs.map((doc) => Video.fromJson(doc.data() as Map<String, dynamic>, doc.id)).toList();
  }
  // Get videos for a chapter
  Future<List<Video>> getVideosByChapter(String chapterId) async {
    final snapshot = await videosRef.where('chapterId', isEqualTo: chapterId).get();
    return snapshot.docs.map((doc) => Video.fromJson(doc.data() as Map<String, dynamic>, doc.id)).toList();
  }

  //get videos for a subject
  Future<List<Video>> getVideosBySubject(String subjectId) async {
    final snapshot = await videosRef.where('subjectId', isEqualTo: subjectId).get();
    return snapshot.docs.map((doc) => Video.fromJson(doc.data() as Map<String, dynamic>, doc.id)).toList();
  }

  //get video by id
  Future<List<Video>> getVideoByID(String videoId) async {
    final snapshot = await videosRef.where('videoId', isEqualTo: videoId).get();
    return snapshot.docs.map((doc) => Video.fromJson(doc.data() as Map<String, dynamic>, doc.id)).toList();
  }

}
