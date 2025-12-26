import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://172.20.123.49:8000/api";


  static Future<Map<String, dynamic>?> getTodayShift(int userId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/shift/today/?user_id=$userId"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return null;
  }

  static Future<List<dynamic>> getFullRoster() async {
    final response = await http.get(
      Uri.parse("$baseUrl/roster/"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data;
    }
    return [];
  }
}
