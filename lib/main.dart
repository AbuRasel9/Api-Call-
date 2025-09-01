import 'package:api_call/provider/products_provider.dart';
import 'package:api_call/utils/theme/app_theme_data.dart';
import 'package:api_call/view/home_screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
        
        ChangeNotifierProvider(create: (context) => ProductProvider(),)
      ],
      child: MaterialApp(
        themeMode: ThemeMode.light,
        theme: AppThemeData.lightThemeData,
        debugShowCheckedModeBanner: false,
        home: const HomeScreen(),
      ),
    );
  }
}