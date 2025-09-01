import 'dart:convert';

import 'package:api_call/common/context_extension.dart';
import 'package:api_call/main.dart';
import 'package:api_call/provider/products_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'widget/person_title_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final _searchProductController=TextEditingController();



  @override
  void dispose() {
    super.dispose();
    _searchProductController.dispose();
  }




  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
          (timeStamp) {
        context.read<ProductProvider>().fetchProductListApi();
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final theme = context.theme;

    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PersonTitleWidget(),
            const SizedBox(height: 10),
            TextFormField(
              controller: _searchProductController,
              decoration: const InputDecoration(
                hintText: 'Search...',
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: productProvider.getAllProduct?.products?.length,
                itemBuilder: (context, index) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text("rasel"),
                ),
              ),
            ),
          ],
        ),
      )),
    );
  }
}
