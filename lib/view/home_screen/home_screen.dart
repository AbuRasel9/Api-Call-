import 'dart:convert';

import 'package:api_call/common/context_extension.dart';
import 'package:api_call/main.dart';
import 'package:api_call/provider/products_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<ProductProvider>().fetchProductListApi();
    },);
  }
  @override
  Widget build(BuildContext context) {
    final productProvider=Provider.of<ProductProvider>(context);
    final theme=context.theme;
    
    return Scaffold(
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Text("Hi Abu Rasel",style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold,),)
          ],
        ),
      )),
    );
  }
}
