import 'dart:convert';
import 'package:flutter_task_3_api_integrated_login_and_dashboard_showing_products/product.dart';
import 'package:http/http.dart' as http;

class Apiservice {
  static Future<bool> login(String userName, String password) async {
    try {
      final res = await http.post(
        Uri.parse("http://192.168.20.65:5127/api/User/Login"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({"userName": userName, "password": password}),
      );
      
      return res.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  static Future<List<Product>> getProduct() async {
    final res = await http.get(
      Uri.parse("https://192.168.21.240:5001/api/products"),
    );
    if (res.statusCode == 200) {
      final List<dynamic> product = jsonDecode(res.body) as List<dynamic>;
      return product
          .map((json) => Product.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('error');
    }
  }
}
