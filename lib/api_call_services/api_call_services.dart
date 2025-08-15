import 'dart:convert';

import 'package:api_call/model/get_all_products.dart';
import 'package:api_call/view/get_api_call_view/get_api_call_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' ;
class ApiCallServices {
  Future<GetAllProductsModel>getAllProducts() async {
    try{
      Response response=await get(Uri.parse("https://dummyjson.com/products"));
      if(response.statusCode==200){
        return GetAllProductsModel.fromJson(jsonDecode(response.body));
      }else{
        throw Exception("Api call Failed");
      }
    }catch(e){
      throw Exception("Give Error $e");
    }
    
  }
}