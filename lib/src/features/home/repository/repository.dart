
import 'dart:convert';
import 'package:http/http.dart' as http;

class HomeRepository {
  static const String url =
      "https://6b06e17e57fa1297bb565c80.mockapi.io/uzum";

  static Future<List> getProducts() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('Failed to load products');
  }

  static Future<void> addProduct(Map data) async {
    final response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Failed to add product');
    }
  }

  static Future<void> deleteProduct(String id) async {
    final response = await http.delete(
      Uri.parse('$url/$id'),
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete product');
    }
  }
}
