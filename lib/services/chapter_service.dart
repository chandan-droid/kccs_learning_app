// services/chapter_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/chapter_model.dart';

class ChapterService {
  final CollectionReference chapterRef = FirebaseFirestore.instance.collection('chapters');

  // Get chapters for a subject
  Future<List<Chapter>> getChaptersBySubject(String subjectId) async {
    final snapshot = await chapterRef.where('subjectId', isEqualTo: subjectId).get();
    return snapshot.docs.map((doc) => Chapter.fromJson(doc.data() as Map<String, dynamic>, doc.id)).toList();
  }

  // Add chapter
  Future<void> addChapter(Chapter chapter) async {
    await chapterRef.add(chapter.toJson());
  }

  // Delete chapter
  Future<void> deleteChapter(String chapterId) async {
    await chapterRef.doc(chapterId).delete();
  }
}
