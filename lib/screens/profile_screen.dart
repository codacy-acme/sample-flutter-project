import 'package:flutter/material.dart';
import '../utils/storage_helper.dart';

// Unused imports
import 'dart:convert';
import 'dart:async';

// Missing key
class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _username = '';
  String _email = '';
  
  // Unused variable
  bool _isEditing = false;
  
  void initState() {
    super.initState();
    _loadProfile();
  }

  // No return type and no async/await
  _loadProfile() {
    // Using print
    print('Loading profile...');
    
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
    
    // No error handling for async operation
    StorageHelper.saveUsername(_username);
    StorageHelper.saveEmail(_email);
    
    // Should use ScaffoldMessenger
    print('Profile saved');
  }

  @override
  Widget build(BuildContext context) {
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
          ],
        ),
      ),
    );
  }
}
