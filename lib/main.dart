import 'package:flutter/material.dart';
import 'screens/home.dart';

void main() {
  runApp(const VirtualFittingApp());
}

class VirtualFittingApp extends StatelessWidget {
  const VirtualFittingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const HomeScreen(),
    );
  }
}
