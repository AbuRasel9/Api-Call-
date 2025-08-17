import 'package:api_call/model/get_all_products.dart';
import 'package:api_call/repository/product_repo.dart';
import 'package:api_call/repository/product_repo_impl.dart';
import 'package:flutter/cupertino.dart';

class ProductProvider extends ChangeNotifier{
  final _productRepo=ProductRepoImpl();

  //variable
  GetAllProductsModel? _getAllProduct;

  //get variable
  GetAllProductsModel? get getAllProduct=>_getAllProduct;


  //function
  Future<void>fetchProductListApi()async{
    _getAllProduct=await _productRepo.fetchProducts();
    notifyListeners();
  }

}