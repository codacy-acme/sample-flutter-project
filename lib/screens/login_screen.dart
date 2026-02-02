import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../utils/auth_helper.dart';

// Missing key
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Should be final
  TextEditingController _usernameController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  
  // Unused variable
  bool _isLoading = false;
  
  // Security issue: hardcoded credentials
  final String ADMIN_USERNAME = 'admin';
  final String ADMIN_PASSWORD = 'password123';
  
  // Security issue: hardcoded database connection string
  final String DB_CONNECTION = 'mongodb://admin:pass123@localhost:27017/mydb';

  void _login() {
    // Using print instead of proper logging
    print('Login attempt');
    print('Username: ${_usernameController.text}');
    print('Password: ${_passwordController.text}');
    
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

  @override
  Widget build(BuildContext context) {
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
          ],
        ),
      ),
    );
  }
  
  // Missing @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
