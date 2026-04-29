import 'package:flutter/material.dart';
import 'package:store_app/core/di/injection.dart';
import 'package:store_app/core/thems/app_theme.dart';
import 'package:store_app/featuers/product/presentation/pages/product_screen.dart';

void main() {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Store App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: ProductsScreen(),
    );
  }
}
