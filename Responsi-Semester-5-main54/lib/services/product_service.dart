import 'dart:convert';

import 'api_service.dart';

class ProductService {
  static Future<Map<String, dynamic>> list(int page) async {
    final res = await ApiService.get('/products?page=$page');
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> show(int id) async {
    final res = await ApiService.get('/products/$id');
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> create(
    String name,
    String description,
    double price,
  ) async {
    final res = await ApiService.post('/products', {
      'name': name,
      'description': description,
      'price': price,
    });
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> update(
    int id,
    String name,
    String description,
    double price,
  ) async {
    final res = await ApiService.put('/products/$id', {
      'name': name,
      'description': description,
      'price': price,
    });
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> delete(int id) async {
    final res = await ApiService.delete('/products/$id');
    return jsonDecode(res.body);
  }
}
