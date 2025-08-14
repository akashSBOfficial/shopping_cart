// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/controller/home_controller.dart';
import 'package:shopping_cart/controller/product_details_controller.dart';
import 'package:shopping_cart/controller/search_screen_controller.dart';
import 'package:shopping_cart/view/get_started_screen.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => HomeScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProductDetailsController(),
        ),
        ChangeNotifierProvider(
          create: (context) => SearchScreenController(),
        )
      ],
      child: MaterialApp(
        home: GetStartedScreen(),
      ),
    );
  }
}