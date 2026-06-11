import 'dart:convert';
import 'package:http/http.dart' as http;

class AiChatRepository {
  // Use localhost for web, 10.0.2.2 for Android emulator if needed.
  static const String _baseUrl = 'http://localhost:8080/api/v1/ai';

  Future<String> sendMessage(String message, Map<String, dynamic> snapshot) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/chat'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'text/plain',
        },
        body: jsonEncode({
          'userMessage': message,
          'snapshot': snapshot,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          return jsonResponse['data'] as String;
        } else {
          throw Exception(jsonResponse['errorMessage'] ?? 'Unknown API error');
        }
      } else {
        throw Exception('Failed to communicate with AI: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
