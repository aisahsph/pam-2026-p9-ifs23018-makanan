import 'package:flutter/material.dart';
import '../data/models/food_model.dart';
import '../data/services/food_service.dart';

class FoodProvider extends ChangeNotifier {
  List<Food> foods = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  bool isGenerating = false;
  String? errorMessage;

  Future<void> fetchFoods() async {
    if (isLoading || !hasMore) return;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await FoodService.getFoods(page);
      List data = result["data"];

      if (data.isEmpty) {
        hasMore = false;
      } else {
        foods.addAll(
          data.map((e) => Food.fromJson(e)).toList(),
        );
        page++;
      }
    } catch (e) {
      errorMessage = e.toString();
      hasMore = false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> generate(String category, int total) async {
    isGenerating = true;
    notifyListeners();

    try {
      await FoodService.generateFoods(category, total);

      foods.clear();
      page = 1;
      hasMore = true;

      await fetchFoods();
    } finally {
      isGenerating = false;
      notifyListeners();
    }
  }
}