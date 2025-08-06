// services/category_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/category_model.dart';

class CategoryService {
  final CollectionReference chapterRef = FirebaseFirestore.instance.collection('categories');

  // Get chapters for a subject
  Future<List<Category>> getCategories() async {
    final snapshot = await chapterRef.get();
    return snapshot.docs.map((doc) => Category.fromJson(doc.data() as Map<String, dynamic>, doc.id)).toList();
  }

  // Add chapter
  // Future<void> addChapter(Chapter chapter) async {
  //   await chapterRef.add(chapter.toJson());
  // }
  //
  // // Delete chapter
  // Future<void> deleteChapter(String chapterId) async {
  //   await chapterRef.doc(chapterId).delete();
  // }
}
