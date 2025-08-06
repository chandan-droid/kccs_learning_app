// providers/category_provider.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/category_model.dart';

class CategoryProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<Category> _categories = [];
  bool isLoading = false;
  Category? selectedCategory;

  List<Category> get categories => _categories;

  Future<void> fetchCategories() async {
    isLoading = true;
    notifyListeners();

    try {
      final snapshot = await _firestore.collection('categories').get();

      _categories = snapshot.docs
          .map((doc) => Category.fromJson(doc.data() as Map<String, dynamic>, doc.id))
          .toList();

      debugPrint("📘 Fetched ${_categories.length} categories");

    } catch (e) {
      debugPrint("❌ Error fetching categories: $e");
      _categories = [];
    }

    isLoading = false;
    notifyListeners();
  }

  void setSelectedCategory(Category category) {
    selectedCategory = category;
    notifyListeners();
  }

  void clearCategories() {
    _categories = [];
    notifyListeners();
  }
}
