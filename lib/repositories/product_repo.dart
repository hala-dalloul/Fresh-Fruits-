import 'package:fresh_fruits_assignment/models/product.dart';
import 'package:fresh_fruits_assignment/view_models/api_services.dart';

class ProductRepo {
  ProductRepo(this._apiServices);
  final ApiServices _apiServices;

  Future<Map<String, dynamic>> getProducts(String slug,int limit,int skip){
    return _apiServices.getProducts(slug,limit,skip);
  }
  Future<List<Product>> searchProducts(String query){
    return _apiServices.searchProducts(query);
  }
  Future<List<Product>> getLimitProducts(int limit){
    return _apiServices.getLimitProducts(limit);
  }
}