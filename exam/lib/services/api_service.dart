import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';
import '../models/question_model.dart';

class ApiService {
  static const baseUrl = 'https://opentdb.com/';

  static Future<List<Category>> fetchCategories() async {
    final res = await http.get(Uri.parse('${baseUrl}api_category.php'));
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      // Map API response to Category model and provide a remote fallback image
      return (data['trivia_categories'] as List)
          .map((e) => Category.fromJson(e))
          .map((c) {
        if (c.image.isNotEmpty) return c;
        // Use picsum with a seed based on the category name so images are stable
        final seed = Uri.encodeComponent(c.name);
        final url = 'https://picsum.photos/seed/$seed/200/200';
        return Category(id: c.id, name: c.name, image: url);
      }).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  static Future<List<Question>> fetchQuestions({
    required int categoryId,
    required int amount,
    required String difficulty,
    required String type,
  }) async {
    final diff = difficulty == 'any' ? '' : '&difficulty=$difficulty';
    final url =
        '${baseUrl}api.php?amount=$amount&category=$categoryId$diff&type=$type';
    final res = await http.get(Uri.parse(url));

    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      return (data['results'] as List)
          .map((e) => Question.fromJson(e))
          .toList();
    } else {
      throw Exception('Failed to load questions');
    }
  }
}
