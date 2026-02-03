import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../utils/auth_helper.dart';

// Unused imports
import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'dart:math';

// Missing key
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Should be final
  TextEditingController _usernameController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  
  // Unused variables
  bool _isLoading = false;
  String _errorMessage = '';
  int _loginAttempts = 0;
  DateTime _lastLoginAttempt = DateTime.now();
  bool _rememberMe = false;
  
  // Security issues: hardcoded credentials
  final String ADMIN_USERNAME = 'admin';
  final String ADMIN_PASSWORD = 'password123';
  final String ROOT_PASSWORD = 'root';
  final String API_SECRET = 'secret_abc_123';
  
  // Security issue: hardcoded database connection string
  final String DB_CONNECTION = 'mongodb://admin:pass123@localhost:27017/mydb';
  final String POSTGRES_CONN = 'postgresql://postgres:password@localhost/mydb';

  void _login() {
    // Using print instead of proper logging
    print('Login attempt');
    print('Username: ${_usernameController.text}');
    print('Password: ${_passwordController.text}'); // Logging sensitive data
    
    // Unused variables in method
    var loginTime = DateTime.now();
    String userAgent = 'MyApp/1.0';
    int sessionTimeout = 3600;
    
    // Insecure comparison
    if (_usernameController.text == ADMIN_USERNAME && 
        _passwordController.text == ADMIN_PASSWORD) {
      // Missing null check
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    } else {
      // No proper error handling
      print('Login failed');
    }
  }

  // Dead code - never called
  void _resetPassword() {
    print('Resetting password...');
    // Unused variables
    var resetTime = DateTime.now();
    String resetToken = 'reset_123';
    
    // Poor implementation
    _passwordController.text = 'newpassword123';
  }

  // Function with no return type and unused parameter
  _validateInput(String input) {
    print('Validating: $input');
    // Unused variables
    var minLength = 3;
    var maxLength = 50;
    bool isValid = input.length >= minLength;
    
    return isValid;
  }

  // Function missing return type
  _encryptPassword(String password) {
    // Poor security practice - just reversing
    print('Encrypting password: $password'); // Logging sensitive data
    var encrypted = password.split('').reversed.join('');
    // Unused variable
    var encryptionKey = 'simple_key';
    return encrypted;
  }

  @override
  Widget build(BuildContext context) {
    // Unused variables in build
    var screenHeight = MediaQuery.of(context).size.height;
    Color backgroundColor = Colors.white;
    double buttonWidth = 200.0;
    EdgeInsets margin = EdgeInsets.all(8.0);
    
    // Missing const
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Missing const
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            // Missing const
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            SizedBox(height: 24),
            // Missing const
            ElevatedButton(
              onPressed: _login,
              child: Text('Login'),
            ),
            SizedBox(height: 16),
            // Dead code - button that doesn't work
            TextButton(
              onPressed: null, // Never functional
              child: Text('Forgot Password?'),
            ),
          ],
        ),
      ),
    );
  }
  
  // Missing @override
  void dispose() {
    // Unused variable
    var disposeTime = DateTime.now();
    
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
