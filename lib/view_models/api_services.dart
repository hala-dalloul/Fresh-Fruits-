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
  Future<Map<String, dynamic>> getProducts(String slug, int limit, int skip) async {
    final url = Uri.parse(
        "${AppApi.api_url}products/category/$slug?limit=$limit&skip=$skip");
    final response = await http.get(url).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List<Product> products = List.from(
        data['products'].map((element) => Product.fromJson(element)),
      );
      return {
        'products': products,
        'total': data['total'] ?? 0,
      };
    } else {
      throw Exception("Failed to load products: ${response.statusCode}");
    }
  }

  Future<List<Product>> searchProducts(String query) async {
    final encodedQuery = Uri.encodeQueryComponent(query);
    final url = Uri.parse('${AppApi.api_url}products/search?q=$encodedQuery');

    final response = await http.get(url)
        .timeout(const Duration(seconds: 10));
    if(response.statusCode == 200){
      final productsJson = jsonDecode(response.body);
      return List.from(productsJson['products'].map((element)=> Product.fromJson(element)));
    }else{
      throw Exception('Filed to load searched products: ${response.statusCode}');
    }
  }
  Future<List<Product>> getLimitProducts(int limit) async {
    final url = Uri.parse('${AppApi.api_url}products?limit=$limit&skip=0');

    final response = await http.get(url)
        .timeout(const Duration(seconds: 10));
    if(response.statusCode == 200){
      final productsJson = jsonDecode(response.body);
      return List.from(productsJson['products'].map((element)=> Product.fromJson(element)));
    }else{
      throw Exception('Filed to load products: ${response.statusCode}');
    }
  }
}