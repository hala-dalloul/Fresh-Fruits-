import 'dart:convert';

import 'package:fresh_fruits_assignment/constants/app_api.dart';
import 'package:fresh_fruits_assignment/models/category.dart';
import 'package:fresh_fruits_assignment/models/product.dart';
import 'package:http/http.dart' as http;

class ApiServices {

  Future<List<String>> getCategoriesName()async{
    final url = Uri.parse(
        "${AppApi.api_url}products/category-list");
    final response = await http.get(url)
        .timeout(const Duration(seconds: 10));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body) ;
      return data.map((element) => element.toString()).toList();
    } else {
      throw Exception("Failed to load categories: ${response.statusCode}");
    }
  }
  Future<List<Product>> getProducts(String slug)async{
    final url = Uri.parse(
        "${AppApi.api_url}products/category/${slug}");
    final response = await http.get(url)
        .timeout(const Duration(seconds: 10));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List.from(data['products'].map((element)=> Product.fromJson(element)));
    } else {
      throw Exception("Failed to load products: ${response.statusCode}");
    }
  }
}