import 'package:flutter/material.dart';
import 'dart:math';
import 'profile_screen.dart';

// Unused import
import 'dart:io';

// Missing key
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Should be final
  List<String> _items = [];
  
  // Unused variable
  int _counter = 0;
  
  // Should use @override
  void initState() {
    super.initState();
    _loadData();
  }

  // No return type
  _loadData() async {
    // Using print
    print('Loading data...');
    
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
    // Potential null issue
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProfileScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                  // Missing const and key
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
}
