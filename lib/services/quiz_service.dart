import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/question.dart';

class QuizService {
  static const String _apiKey =
      'qa_sk_81fd7a9313335cc44581f230229d3e199e807794'; // use your regenerated key
  static const String _baseUrl = 'https://quizapi.io/api/v1/questions';

  Future<List<Question>> fetchQuestions({
    int limit = 10,
    String difficulty = 'Easy',
    String category = 'Programming',
  }) async {
    final uri = Uri.parse(
      '$_baseUrl?limit=$limit&difficulty=$difficulty&category=$category',
    );

    try {
      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer $_apiKey',
          'X-Api-Key': _apiKey,
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        // Format: { success: true, data: [...] }
        if (decoded is Map && decoded['success'] == true) {
          final data = decoded['data'] as List<dynamic>;
          return data.map((item) => Question.fromJson(item)).toList();
        }

        // Fallback: plain list format
        if (decoded is List) {
          return decoded.map((item) => Question.fromJson(item)).toList();
        }

        throw Exception('Unexpected response format');
      } else {
        throw Exception('HTTP error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to fetch questions: $e');
    }
  }
}
