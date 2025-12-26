import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // Update baseUrl to point to your local machine (php artisan serve default: http://127.0.0.1:8000)
  // For physical devices on the same Wi‑Fi network use your PC IP (example: http://192.168.1.19:8000/api)
  static const String baseUrl =
      'http://192.168.1.6:8000/api'; // device on Wi‑Fi

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  static Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  static Future<http.Response> get(String path) async {
    final uri = Uri.parse('$baseUrl$path');
    final token = await getToken();
    return http.get(
      uri,
      headers: token != null ? {'Authorization': 'Bearer $token'} : {},
    );
  }

  static Future<http.Response> post(
    String path,
    Map<String, dynamic> body,
  ) async {
    final uri = Uri.parse('$baseUrl$path');
    final token = await getToken();
    return http.post(
      uri,
      body: jsonEncode(body),
      headers: {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      },
    );
  }

  static Future<http.Response> put(
    String path,
    Map<String, dynamic> body,
  ) async {
    final uri = Uri.parse('$baseUrl$path');
    final token = await getToken();
    return http.put(
      uri,
      body: jsonEncode(body),
      headers: {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      },
    );
  }

  static Future<http.Response> delete(String path) async {
    final uri = Uri.parse('$baseUrl$path');
    final token = await getToken();
    return http.delete(
      uri,
      headers: token != null ? {'Authorization': 'Bearer $token'} : {},
    );
  }
}
