import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:kccs_learning_app/services/video_service.dart';

import '../models/video_model.dart';


class VideoProvider extends ChangeNotifier{
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;


  Video? selectedVideo;
  List<Video> allVideos = []; // All videos
  Map<String, List<Video>> subjectVideos = {}; // subjectId -> videos
  List<Video> currentSubjectVideos = [];

  bool isLoading = false;

  List<Video> get freeVideos =>
      allVideos.where((v) => !v.isPaid).toList();

  List<Video> get videos => currentSubjectVideos;

  Future<void> fetchAllVideos() async {
    isLoading = true;
    notifyListeners();

    try {
      final snapshot = await _firestore
          .collection('videos')
          .orderBy('createdAt', descending: true)
          .get();

      allVideos = snapshot.docs
          .map((doc) => Video.fromJson(doc.data(), doc.id))
          .toList();

      // Group by subject
      subjectVideos.clear();
      for (var video in allVideos) {
        subjectVideos.putIfAbsent(video.subjectId, () => []);
        subjectVideos[video.subjectId]!.add(video);
      }

      // ✅ Debug logs
      print("✅ [fetchAllVideos] Total videos: ${allVideos.length}");
      for (var video in allVideos) {
        print("• ${video.title} | subjectId: ${video.subjectId} | Paid: ${video.isPaid}");
      }

      print("✅ Grouped by SubjectId:");
      subjectVideos.forEach((key, list) {
        print("• $key => ${list.length} videos");
      });

    } catch (e) {
      print("❌ Error fetching all videos: $e");
      allVideos = [];
    }

    isLoading = false;
    notifyListeners();
  }


  Future<void> fetchBySubjectId(String subjectId) async {
    isLoading = true;
    notifyListeners();

    try {
      final snapshot = await _firestore
          .collection('videos')
          .where('subjectId', isEqualTo: subjectId)
          .orderBy('createdAt', descending: true)
          .get();

      currentSubjectVideos = snapshot.docs
          .map((doc) => Video.fromJson(doc.data(), doc.id))
          .toList();

      // ✅ Debug logs
      print("✅ [fetchBySubjectId] subjectId: $subjectId");
      print("Videos found: ${currentSubjectVideos.length}");
      for (var video in currentSubjectVideos) {
        print("• ${video.title} | Paid: ${video.isPaid}");
      }

    } catch (e) {
      print("❌ Error fetching videos by subjectId: $e");
      currentSubjectVideos = [];
    }

    isLoading = false;
    notifyListeners();
  }




  /// Fetch video by ID
  Future<void> fetchById(String videoId) async {
    isLoading = true;
    notifyListeners();

    try {
      final doc = await _firestore.collection('videos').doc(videoId).get();
      if (doc.exists) {
        selectedVideo = Video.fromJson(doc.data()!, doc.id);
      } else {
        selectedVideo = null;
      }
    } catch (e) {
      print("Error fetching video by ID: $e");
      selectedVideo = null;
    }

    isLoading = false;
    notifyListeners();
  }

  /// Fetch videos by chapter ID
  Future<void> fetchByChapterId(String chapterId) async {
    isLoading = true;
    notifyListeners();

    try {
      final snapshot = await _firestore
          .collection('videos')
          .where('chapterId', isEqualTo: chapterId)
          .orderBy('createdAt', descending: true)
          .get();

      allVideos = snapshot.docs
          .map((doc) => Video.fromJson(doc.data(), doc.id))
          .toList();
    } catch (e) {
      print("Error fetching videos by chapterId: $e");
      allVideos = [];
    }

    isLoading = false;
    notifyListeners();
  }



  /// Optional: Add, Delete, Clear

  Future<void> addVideo(Video video) async {
    try {
      await _firestore.collection('videos').add(video.toJson());
      await fetchByChapterId(video.chapterId);
    } catch (e) {
      print("Error adding video: $e");
    }
  }

  Future<void> deleteVideo(String videoId) async {
    try {
      await _firestore.collection('videos').doc(videoId).delete();
    } catch (e) {
      print("Error deleting video: $e");
    }
  }

  void clearVideos() {
    allVideos = [];
    notifyListeners();
  }
}