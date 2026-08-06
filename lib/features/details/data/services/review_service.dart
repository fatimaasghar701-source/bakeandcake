import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/review.dart';

class ReviewService {
  Future<List<Review>> getReviews({int skip = 0}) async {
    final url = Uri.parse("https://dummyjson.com/comments?limit=5&skip=$skip");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> commentsJson = data['comments'] ?? [];
      return commentsJson.map((json) => Review.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load reviews');
    }
  }
}
