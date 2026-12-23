import 'package:fresh_fruits_assignment/repositories/category_repo.dart';
import 'package:fresh_fruits_assignment/repositories/product_repo.dart';
import 'package:fresh_fruits_assignment/view_models/api_services.dart';
import 'package:fresh_fruits_assignment/view_models/service.dart';
import 'package:get_it/get_it.dart';


GetIt getIt = GetIt.instance;

void setUpLocator() {
  getIt.registerLazySingleton<NavigationService>(() =>NavigationService());
  getIt.registerLazySingleton<ApiServices>(() => ApiServices());
  getIt.registerSingleton<CategoryRepo>(CategoryRepo(getIt<ApiServices>()));
  getIt.registerSingleton<ProductRepo>(ProductRepo(getIt<ApiServices>()));

}