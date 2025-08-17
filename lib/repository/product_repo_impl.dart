import 'package:api_call/data/network/network_api_services.dart';
import 'package:api_call/model/get_all_products.dart';
import 'package:api_call/repository/product_repo.dart';

class ProductRepoImpl extends ProductRepo{
  final _apiService=NetworkApiService();
  
  @override
  Future<GetAllProductsModel> fetchProducts() async {
    final response=await _apiService.getRequest("https://dummyjson.com/products",);
    return GetAllProductsModel.fromJson(response);
    

  }
  
}