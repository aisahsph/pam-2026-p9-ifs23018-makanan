import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';

class FoodService {
  static Future<Map<String, dynamic>> getFoods(int page) async {
    final response = await http.get(
      Uri.parse("${ApiConstants.foods}?page=$page&per_page=10"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load foods");
    }
  }

  static Future<void> generateFoods(String category, int total) async {
    final response = await http.post(
      Uri.parse(ApiConstants.generate),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "category": category,
        "total": total,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to generate foods");
    }
  }
}