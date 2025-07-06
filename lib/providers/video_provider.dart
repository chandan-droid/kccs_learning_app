import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:kccs_learning_app/services/video_service.dart';

import '../models/video_model.dart';


class VideoProvider extends ChangeNotifier{
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;


  List<Video> videos = [];
  Video? selectedVideo;
  bool isLoading = false;

  List<Video> get _videos => videos;
  Video? get _selectedVideo => selectedVideo;
  bool get _isLoading => isLoading;

  //fetch all videos
  Future<void> fetchAllVideos() async {
    isLoading = true;
    notifyListeners();

    try {
      final snapshot = await _firestore
          .collection('videos')
          .orderBy('createdAt', descending: true)
          .get();

      videos = snapshot.docs
          .map((doc) => Video.fromJson(doc.data(), doc.id))
          .toList();
    } catch (e) {
      print("Error fetching all videos: $e");
      videos = [];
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

      videos = snapshot.docs
          .map((doc) => Video.fromJson(doc.data(), doc.id))
          .toList();
    } catch (e) {
      print("Error fetching videos by chapterId: $e");
      videos = [];
    }

    isLoading = false;
    notifyListeners();
  }

  /// Fetch videos by subject ID
  Future<void> fetchBySubjectId(String subjectId) async {
    isLoading = true;
    notifyListeners();

    try {
      final snapshot = await _firestore
          .collection('videos')
          .where('subjectId', isEqualTo: subjectId)
          .orderBy('createdAt', descending: true)
          .get();

      videos = snapshot.docs
          .map((doc) => Video.fromJson(doc.data(), doc.id))
          .toList();
    } catch (e) {
      print("Error fetching videos by subjectId: $e");
      videos = [];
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
    videos = [];
    notifyListeners();
  }
}