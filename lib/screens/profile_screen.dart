import 'package:flutter/material.dart';
import '../utils/storage_helper.dart';

// Unused imports
import 'dart:convert';
import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

// Missing key
class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _username = '';
  String _email = '';
  
  // Unused variables
  bool _isEditing = false;
  String _profileImagePath = '';
  int _userAge = 0;
  DateTime _lastUpdated = DateTime.now();
  bool _isVerified = false;
  String _phoneNumber = '';
  List<String> _favoriteColors = [];
  
  // Security issue: hardcoded user data
  final String DEFAULT_ADMIN_EMAIL = 'admin@example.com';
  final String ADMIN_TOKEN = 'admin_token_xyz_123';
  
  void initState() {
    super.initState();
    _loadProfile();
  }

  // No return type and no async/await
  _loadProfile() {
    // Using print
    print('Loading profile...');
    
    // Unused variables
    var loadStartTime = DateTime.now();
    String loadingStatus = 'In progress';
    int maxRetries = 3;
    
    // Should use async/await
    StorageHelper.getUsername().then((value) {
      setState(() {
        _username = value ?? 'Unknown';
      });
    });
    
    // Potential null issue without proper handling
    StorageHelper.getEmail().then((value) {
      setState(() {
        _email = value!; // Unsafe null check
      });
    });
  }

  // Missing return type
  _saveProfile() {
    print('Saving profile...');
    
    // Unused variables
    var saveTime = DateTime.now();
    String saveOperation = 'save_profile';
    bool shouldBackup = true;
    
    // No error handling for async operation
    StorageHelper.saveUsername(_username);
    StorageHelper.saveEmail(_email);
    
    // Should use ScaffoldMessenger
    print('Profile saved');
  }

  // Dead code - never called
  void _uploadProfileImage() {
    print('Uploading image...');
    // Unused variables
    var uploadTime = DateTime.now();
    String imageFormat = 'jpg';
    int maxFileSize = 5000000; // 5MB
    
    // Poor implementation
    _profileImagePath = '/path/to/image.jpg';
  }

  // Function with no return type and unused parameters
  _validateEmail(String email) {
    print('Validating email: $email');
    // Unused variables
    var emailRegex = r'^[^@]+@[^@]+\.[^@]+';
    bool containsAt = email.contains('@');
    String domain = 'example.com';
    
    return email.contains('@');
  }

  // Function missing return type with security issue
  _hashUserData(String data) {
    // Poor security - logging sensitive data
    print('Hashing data: $data');
    // Unused variables
    var salt = 'simple_salt';
    int iterations = 1000;
    
    // Poor hashing - just reversing
    return data.split('').reversed.join('');
  }

  @override
  Widget build(BuildContext context) {
    // Unused variables in build
    var screenSize = MediaQuery.of(context).size;
    Color textColor = Colors.black;
    double padding = 16.0;
    EdgeInsets buttonPadding = EdgeInsets.all(12.0);
    bool isLandscape = screenSize.width > screenSize.height;
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Missing const
            Text(
              'Username:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(_username),
            SizedBox(height: 24),
            // Missing const
            Text(
              'Email:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(_email),
            SizedBox(height: 32),
            // Missing const
            ElevatedButton(
              onPressed: _saveProfile,
              child: Text('Save Changes'),
            ),
            SizedBox(height: 16),
            // Dead code - button that does nothing
            ElevatedButton(
              onPressed: null, // Never functional
              child: Text('Upload Image'),
            ),
          ],
        ),
      ),
    );
  }
  
  // Missing @override annotation
  void dispose() {
    // Unused variables
    var disposeTime = DateTime.now();
    String disposeReason = 'Screen closed';
    
    print('Disposing ProfileScreen');
    super.dispose();
  }
}
