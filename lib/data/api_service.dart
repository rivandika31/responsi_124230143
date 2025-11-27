import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const baseUrl = 'https://restaurant-api.dicoding.dev';

  Future<List<dynamic>> getList() async {
    final res = await http.get(Uri.parse('$baseUrl/list'));
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return data['restaurants'];
    }
    throw Exception('Failed to load');
  }


  Future<Map<String, dynamic>> getDetail(String id) async {
    final res = await http.get(Uri.parse('$baseUrl/detail/$id'));
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return data['restaurant'];
    }
    throw Exception('Failed to load');
  }


  Future<List<dynamic>> search(String q) async {
    final res = await http.get(Uri.parse('$baseUrl/search?q=$q'));
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return data['restaurants'];
    }
    throw Exception('Failed to search');
  }
}