import 'dart:convert';

import 'package:api_call/model/comments_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' ;
class ApiCallServices {
  Future<List<CommentsModel>>getAllComments()async{
    try{
      Response response=await get(Uri.parse("https://jsonplaceholder.typicode.com/comments"));
      final List<dynamic> data=jsonDecode(response.body);

      if(response.statusCode==200){
        return data.map((e)=>CommentsModel.fromJson(e)).toList();
      }
      return [];

    }catch(e){
      debugPrint("give error --------------------$e");
    }
    return [];

  }
}