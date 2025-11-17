import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/question.dart';

class ApiService {
  static const String baseUrl = 'https://opentdb.com/api.php';

  // Fetch categories from API
  static Future<List<Map<String, dynamic>>> fetchCategories() async {
    final response = await http.get(Uri.parse('https://opentdb.com/api_category.php'));
    
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List<Map<String, dynamic>> categories = [];
      
      for (var category in data['trivia_categories']) {
        categories.add({
          'id': category['id'],
          'name': category['name'],
        });
      }
      return categories;
    } else {
      throw Exception('Failed to load categories');
    }
  }

  // Enhanced fetchQuestions with dynamic parameters
  static Future<List<Question>> fetchQuestions({
    int amount = 10,
    int category = 9, // Default to General Knowledge
    String difficulty = 'easy', // Default to easy
    String type = 'multiple', // Default to multiple choice
  }) async {
    final Map<String, String> params = {
      'amount': amount.toString(),
      'category': category.toString(),
      'difficulty': difficulty,
      'type': type,
    };

    // Remove difficulty if it's 'any'
    if (difficulty == 'any') {
      params.remove('difficulty');
    }

    // Remove category if it's 0 (any category)
    if (category == 0) {
      params.remove('category');
    }

    // Remove type if it's 'any'
    if (type == 'any') {
      params.remove('type');
    }

    final Uri uri = Uri.parse('$baseUrl?${Uri(queryParameters: params).query}');

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List<Question> questions = (data['results'] as List)
          .map((questionData) => Question.fromJson(questionData))
          .toList();
      return questions;
    } else {
      throw Exception('Failed to load questions. Status code: ${response.statusCode}');
    }
  }
}