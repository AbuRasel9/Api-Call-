import 'package:api_call/api_call_services/api_call_services.dart';
import 'package:api_call/model/get_all_products.dart';
import 'package:flutter/cupertino.dart';

class CommentsProvider extends ChangeNotifier{

  //variable
  List<CommentsModel> _allCommentsList=[];

  //get variable
  List<CommentsModel>get allCommentsList=>_allCommentsList;


  //function
  Future<void>getAllCommentList()async{
    _allCommentsList=await ApiCallServices().getAllComments();
    notifyListeners();
  }

}