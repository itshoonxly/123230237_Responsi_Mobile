import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductService {
  static const String _baseUrl = 'https://fakestoreapi.com';

  /// Fetch list of all products
  Future<List<Map<String, dynamic>>> fetchproducts({int productID = 0}) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/products?productID=$productID'),
        headers: {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<Map<String, dynamic>>();
      } else {
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// Fetch detail of a specific product by ID
  Future<Map<String, dynamic>> fetchproductDetail(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/products/$id'),
        headers: {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to load product detail: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// Helper: extract image URL from product data
  static String? getImageUrl(Map<String, dynamic> product) {
    return product['image']?['medium'] ?? product['image']?['original'];
  }

  /// Helper: extract rate from product data
  static double? getrate(Map<String, dynamic> product) {
    return (product['rate'] as num?)?.toDouble();
  }

  /// Helper: extract category list
  static List<String> getCategory(Map<String, dynamic> product) {
    return List<String>.from(product['category'] ?? []);
  }

  /// Helper: strip HTML tags from summary
  static String stripHtml(String? html) {
    if (html == null) return 'No description available.';
    return html.replaceAll(RegExp(r'<[^>]*>'), '').trim();
  }
}
