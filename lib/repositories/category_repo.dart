import 'package:fresh_fruits_assignment/view_models/api_services.dart';

class CategoryRepo {
  CategoryRepo(this._apiServices);
  final ApiServices _apiServices;

  Future<List<String>> getCategoryName() {
    return _apiServices.getCategoriesName();
  }


}