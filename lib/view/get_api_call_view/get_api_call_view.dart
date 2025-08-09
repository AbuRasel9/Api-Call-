import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/get_comments_provider.dart';
class GetApiCallView extends StatefulWidget {
  const GetApiCallView({super.key});

  @override
  State<GetApiCallView> createState() => _GetApiCallViewState();
}

class _GetApiCallViewState extends State<GetApiCallView> {
  late Future<void> _commentsFuture;

  @override
  void initState() {
    super.initState();
      _commentsFuture=context.read<CommentsProvider>().getAllCommentList();
  }
  @override
  Widget build(BuildContext context) {
    final commentsProvider=Provider.of<CommentsProvider>(context);
    return Scaffold(
        appBar: AppBar(
          title: const Text("Get All Data Form Api Call"),
        ),
        body: Padding(
            padding: const EdgeInsets.all(
          15,
        ),
        child: FutureBuilder(future: _commentsFuture, builder: (context, snapshot) {
          if(snapshot.connectionState==ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator(),);
          }else if(snapshot.hasError){
            return Center(child: Text("Error:${snapshot.error}"),);
          }else if(commentsProvider.allCommentsList.isEmpty){
            return const Center(child: Text("No Comments Found"),);
          }
          return ListView.builder(
            itemCount: commentsProvider.allCommentsList.length,
            itemBuilder: (context, index) {
            final comment=commentsProvider.allCommentsList[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0,),
              child: ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10,)),
                tileColor: Colors.grey.shade200,
                leading: CircleAvatar(radius: 15,child: Text(comment.id?.toString() ?? ""),),
                title: Text(comment.name?.toString() ?? "",style:const TextStyle(fontSize: 15,fontWeight: FontWeight.w500),),
                subtitle: Text(comment.body?.toString() ?? ""),
              ),
            );
          },);
        },)


        ),



    );
  }
}
