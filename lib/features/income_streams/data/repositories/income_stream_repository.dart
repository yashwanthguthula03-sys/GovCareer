import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/income_stream_model.dart'; // Ensure this path matches your setup

class IncomeStreamRepository {
  
  // Use 10.0.2.2 for Android Emulators, or localhost for iOS Simulators
  final String backendUrl = 'http://localhost:8088/api/v1/income-streams';

  Future<List<IncomeStreamModel>> fetchIncomeStreams() async {
    try {
      final response = await http.get(Uri.parse(backendUrl));

      if (response.statusCode == 200) {
        // 1. Backend answered successfully! Decode the JSON.
        List<dynamic> jsonList = jsonDecode(response.body);
        
        // 2. Convert the raw JSON into your clean Flutter Models
        return jsonList.map((json) => IncomeStreamModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load side hustles. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Could not connect to the Java backend: $e');
    }
  }
}