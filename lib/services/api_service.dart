import 'dart:convert';
import '../models/user_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = 'https://dummyjson.com';
  static const Duration _timeout = Duration(seconds: 10);

  static Future<List<User>> fetchUsers() async {
    try {
      final uri = Uri.parse('$_baseUrl/users');
      final response = await http.get(uri).timeout(_timeout);

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final List usersJson = data['users'] as List;
        return usersJson
            .map((j) => User.fromJson(j as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Server error. Please try again later.');
      }
    } catch (e) {
      throw Exception('Something went wrong: ${e.toString()}');
    }
  }

  static Future<List<User>> searchUsers(String query) async {
    try {
      final uri = Uri.parse(
        '$_baseUrl/users/search?q=${Uri.encodeComponent(query)}',
      );
      final response = await http.get(uri).timeout(_timeout);

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final List usersJson = data['users'] as List;
        return usersJson
            .map((j) => User.fromJson(j as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Search failed. Please try again.');
      }
    } catch (e) {
      throw Exception('Search error: ${e.toString()}');
    }
  }
}
