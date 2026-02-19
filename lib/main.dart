import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ECommerceUno());
}

class ECommerceUno extends StatelessWidget {
  const ECommerceUno({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Commerce Deportivo',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.lightGreen,
      ),
      home: const HomeScreen(),
    );
  }
}
