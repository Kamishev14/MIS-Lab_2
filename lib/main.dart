import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';

void main() {
  runApp(const MyMealsApp());
}

class MyMealsApp extends StatelessWidget {
  const MyMealsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Meals App",
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const CategoriesScreen(),
    );
  }
}
