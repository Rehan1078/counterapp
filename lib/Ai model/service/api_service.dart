import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:counterapp/Api/Api_URl/api_url.dart';

class ApiService {
  String OPENROUTER_API_KEY = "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";

  Future<String> getOpenRouterResponse(String input) async {
    const endpoint = 'https://openrouter.ai/api/v1/chat/completions';

    final headers = {
      'Authorization': 'Bearer $OPENROUTER_API_KEY',
      'Content-Type': 'application/json',
    };

    final body = {
      'model': 'openai/gpt-5.1-chat',
      'messages': [
        {'role': 'user', 'content': input},
      ],
      'max_tokens': 100,
      'temperature': 0.7,
    };

    try {
      final response = await http.post(
        Uri.parse(endpoint),
        headers: headers,
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'];
      } else {
        print("Error: ${response.body}");
        throw Exception("Failed to fetch response");
      }
    } catch (e) {
      print("API Error: $e");
      return "NULL";
    }
  }
}
