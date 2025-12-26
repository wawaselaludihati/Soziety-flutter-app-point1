import 'dart:convert';

import 'api_service.dart';

class AuthService {
  static Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
    String passwordConfirmation,
  ) async {
    final res = await ApiService.post('/register', {
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
    });

    final decoded = jsonDecode(res.body);
    if (res.statusCode == 201 && decoded['token'] != null) {
      await ApiService.saveToken(decoded['token']);
    }

    return decoded;
  }

  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    final res = await ApiService.post('/login', {
      'email': email,
      'password': password,
    });

    if (res.statusCode == 200) {
      final decoded = jsonDecode(res.body);
      if (decoded['token'] != null) {
        await ApiService.saveToken(decoded['token']);
      }
      return decoded;
    }

    return jsonDecode(res.body);
  }

  static Future<void> logout() async {
    await ApiService.post('/logout', {});
    await ApiService.removeToken();
  }

  static Future<Map<String, dynamic>> profile() async {
    final res = await ApiService.get('/profile');
    return jsonDecode(res.body);
  }
}
