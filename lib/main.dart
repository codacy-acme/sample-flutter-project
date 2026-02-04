import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

// Unused import - issue
import 'dart:async';
import 'dart:typed_data'; // Another unused import
import 'dart:math'; // Yet another unused import

void main() {
  // Missing error handling
  runApp(MyApp());
}

// Missing key in widget constructor
class MyApp extends StatelessWidget {
  // Unused variable in class
  final String unusedAppVersion = '1.0.0';
  
  @override
  Widget build(BuildContext context) {
    // Unused variable in method
    var unusedThemeMode = ThemeMode.light;
    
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

// Global variables - bad practice
var globalCounter = 0;
String globalUserName = '';
List globalItems = []; // Missing type annotation

// Function with no return type declaration
getData() {
  // Using print instead of proper logging
  print('Getting data...');
  
  // Unused variables
  var unusedVar = 'This is never used';
  int anotherUnusedVar = 42;
  DateTime unnecessaryTimestamp = DateTime.now();
  
  return 'Some data';
}

// Function with security issue - hardcoded API key
String getApiKey() {
  // Security issue: hardcoded secret
  return 'sk_live_51234567890abcdefghijklmno';
}

// Function with hardcoded database credentials
getDbConnection() {
  // Multiple security issues
  var host = 'prod-db.example.com';
  var username = 'root';
  var password = 'admin123'; // Hardcoded password
  var apiSecret = 'secret_key_xyz_12345';
  
  print('Connecting to database...'); // Logging sensitive info
  return 'mongodb://$username:$password@$host/myapp';
}

// Dead code that's never called
void deadFunction() {
  print('This function is never used');
  var deadVariable = 'This will never be used';
}

// Function with poor null safety
processUser(user) { // Missing type annotation
  // Potential null pointer exception
  print(user.name);
  print(user.email.toLowerCase());
  
  // Unused variable
  var processingTime = DateTime.now();
}
