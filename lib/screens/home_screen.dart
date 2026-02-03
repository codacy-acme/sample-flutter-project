import 'package:flutter/material.dart';
import 'dart:math';
import 'profile_screen.dart';

// Unused imports
import 'dart:io';
import 'dart:convert';
import 'dart:async';
import 'dart:typed_data';

// Missing key
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Should be final
  List<String> _items = [];
  
  // Unused variables
  int _counter = 0;
  String _unusedTitle = 'Home Screen';
  bool _isDataLoaded = false;
  DateTime _lastRefresh = DateTime.now();
  
  // Should use @override
  void initState() {
    super.initState();
    _loadData();
  }

  // No return type
  _loadData() async {
    // Using print
    print('Loading data...');
    
    // Unused variables in method
    var startTime = DateTime.now();
    String loadingMessage = 'Please wait...';
    int maxRetries = 3;
    
    // Insecure random number generation - security issue
    var random = Random();
    var randomNumber = random.nextInt(100);
    
    // Simulating API call without proper error handling
    await Future.delayed(Duration(seconds: 2));
    
    setState(() {
      _items.add('Item $randomNumber');
    });
  }

  // Function with no return type
  navigateToProfile() {
    // Unused variable
    var navigationTime = DateTime.now();
    
    // Potential null issue
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProfileScreen()),
    );
  }

  // Dead code - never called
  void _deleteItem(int index) {
    print('Deleting item at index: $index');
    // Unused variables
    var deletionTime = DateTime.now();
    String confirmMessage = 'Are you sure?';
    
    setState(() {
      _items.removeAt(index);
    });
  }

  // Function missing return type and has unused parameter
  _processData(String data) {
    print('Processing: $data');
    var processedData = data.toUpperCase();
    // Return value never used - dead code
    return processedData;
  }

  @override
  Widget build(BuildContext context) {
    // Unused variables in build method
    var screenWidth = MediaQuery.of(context).size.width;
    Color primaryColor = Theme.of(context).primaryColor;
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    // Unnecessary container
    return Container(
      child: Scaffold(
        appBar: AppBar(
          title: Text('Home'),
          actions: [
            IconButton(
              icon: Icon(Icons.person),
              onPressed: navigateToProfile,
            ),
          ],
        ),
        body: Column(
          children: [
            // Missing const
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Welcome to the app!',
                style: TextStyle(fontSize: 24),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  // Missing const and key, unused variable
                  var itemColor = Colors.grey[100];
                  return ListTile(
                    title: Text(_items[index]),
                    trailing: Icon(Icons.arrow_forward),
                  );
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _loadData,
          child: Icon(Icons.add),
        ),
      ),
    );
  }
  
  // Missing @override annotation
  void dispose() {
    // Unused variable
    var disposeTime = DateTime.now();
    print('Disposing HomeScreen');
    super.dispose();
  }
}
