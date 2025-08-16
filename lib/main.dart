import 'package:flutter/material.dart';
import 'package:restapi/views/CounterApp.dart';
import 'package:restapi/views/homescreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Counterapp(),
      debugShowCheckedModeBanner: false,
    );
  }
}

