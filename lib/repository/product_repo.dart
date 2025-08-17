import 'package:api_call/model/get_all_products.dart';

abstract class ProductRepo{

  //fetch all product data
  Future<GetAllProductsModel>fetchProducts();
}