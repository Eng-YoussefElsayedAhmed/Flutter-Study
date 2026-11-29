import 'package:flutter/material.dart';
import 'login.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 3',
      debugShowCheckedModeBanner: false,
      home: Login(),
    );
  }
}
