import 'dart:convert';
import 'package:bakeandcake/features/Home/data/model/meal.dart';
import 'package:http/http.dart' as http;

class MealService {
  Future<List<Meal>> getDesserts() async {
    final url = Uri.parse(
      "https://www.themealdb.com/api/json/v1/1/filter.php?c=Dessert",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> mealsJson = data['meals'] ?? [];
      return mealsJson.map((json) => Meal.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load desserts');
    }
  }
}
