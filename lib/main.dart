import 'package:api_call/provider/get_comments_provider.dart';
import 'package:api_call/view/get_api_call_view/get_api_call_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        
        ChangeNotifierProvider(create: (context) => CommentsProvider(),)
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: GetApiCallView(),
      ),
    );
  }
}
