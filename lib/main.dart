import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

// Unused import - issue
import 'dart:async';

void main() {
  // Missing error handling
  runApp(MyApp());
}

// Missing key in widget constructor
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sample Flutter App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Global variable - bad practice
var globalCounter = 0;

// Function with no return type declaration
getData() {
  // Using print instead of proper logging
  print('Getting data...');
  
  // Unused variable
  var unusedVar = 'This is never used';
  
  return 'Some data';
}

// Function with security issue - hardcoded API key
String getApiKey() {
  // Security issue: hardcoded secret
  return 'sk_live_51234567890abcdefghijklmno';
}
