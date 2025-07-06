// services/subject_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/subject_model.dart';

class SubjectService {
  final CollectionReference subjectRef = FirebaseFirestore.instance.collection('subjects');

  // Get all subjects
  Future<List<Subject>> getAllSubjects() async {
    final snapshot = await subjectRef.get();
    return snapshot.docs.map((doc) => Subject.fromJson(doc.data() as Map<String, dynamic>, doc.id)).toList();
  }

  // Add subject
  Future<void> addSubject(Subject subject) async {
    await subjectRef.add(subject.toJson());
  }

  // Delete subject
  Future<void> deleteSubject(String subjectId) async {
    await subjectRef.doc(subjectId).delete();
  }
}
