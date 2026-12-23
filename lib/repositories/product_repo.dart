import 'package:fresh_fruits_assignment/models/product.dart';
import 'package:fresh_fruits_assignment/view_models/api_services.dart';

class ProductRepo {
  ProductRepo(this._apiServices);
  final ApiServices _apiServices;

  Future<List<Product>> getProducts(String slug){
    return _apiServices.getProducts(slug);
  }
}