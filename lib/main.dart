import 'package:flutter/material.dart';
import 'package:flutter_project1/screens/home_page.dart';
import 'package:flutter_project1/screens/portfolio_page.dart';
import 'package:flutter_project1/screens/root_page.dart';
import 'package:flutter_project1/screens/signup_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SignupPage(),
    );
  }
}

