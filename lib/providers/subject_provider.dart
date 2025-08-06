import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import '../models/subject_model.dart';

class SubjectProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<Subject> subjects = [];
  bool isLoading = false;

  Subject? _selectedSubject;

  List<Subject> get allSubjects => subjects;
  Subject? get selectedSubject => _selectedSubject;

  void setSelectedSubject(Subject subject) {
    _selectedSubject = subject;
    notifyListeners();
  }

  Future<void> fetchSubjects() async {
    isLoading = true;
    notifyListeners();

    try {
      final snapshot = await _firestore.collection('subjects').get();

      subjects = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return Subject(
          subjectId: doc.id,
          title: data['title'],
          language: data['language'],
          thumbnailUrl: data['thumbnailUrl'],
          createdAt: data['createdAt'].toDate(),
        );
      }).toList();

      if (_selectedSubject == null && subjects.isNotEmpty) {
        _selectedSubject = subjects.first;
      }
    } catch (e) {
      print("Error fetching subjects: $e");
      subjects = [];
    }

    isLoading = false;
    notifyListeners();
  }
}
