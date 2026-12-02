import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mission_product/product.dart';

class Apiservice {
  static Future<List<Product>> getproduct() async {
    final res = await http.get(
      Uri.parse("https://192.168.21.240:5001/api/products"),
    );
    if (res.statusCode == 200) {
      List<dynamic> product = jsonDecode(res.body) as List<dynamic>;
      return product
          .map((json) => Product.fromJSON(json as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception("Couldn't");
    }
  }

  static Future<bool> login(String username, String password) async {
    try {
      final res = await http.post(
        Uri.parse("http://192.168.20.65:5127/api/User/Login"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({"userName": username, "password": password}),
      );
      return res.statusCode == 200;
    } catch (e) {
      debugPrint("Error in Login: $e");
      return false;
    }
  }

  static Future<bool> register(
    String username,
    String email,
    String department,
    String title,
    String password,
    int age,
  ) async {
    try {
      final res = await http.post(
        Uri.parse("http://192.168.20.65:5127/api/User/Registration"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({
          "username": username,
          "email": email,
          "department": department,
          "title": title,
          "password": password,
          "age": age,
        }),
      );
      return res.statusCode == 200;
    } catch (e) {
      debugPrint("Error in register: $e");
      return false;
    }
  }
}
