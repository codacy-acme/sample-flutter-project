import 'package:http/http.dart' as http;
import 'dart:convert';

// Unused imports
import 'dart:io';
import 'dart:async';

class NetworkHelper {
  // Security issue: hardcoded API endpoint with credentials
  static final String BASE_URL = 'https://api.example.com';
  static final String API_KEY = 'AIzaSyD1234567890abcdefghijklmno';
  
  // Unused variable
  static int _requestCount = 0;

  // No return type
  static fetchData(String endpoint) async {
    // Using print
    print('Fetching from: $endpoint');
    
    // Unused variable
    var startTime = DateTime.now();
    
    try {
      // Security issue: no SSL certificate validation
      final response = await http.get(
        Uri.parse('$BASE_URL/$endpoint'),
        headers: {
          'Authorization': 'Bearer $API_KEY', // Hardcoded API key
        },
      );
      
      // No proper status code checking
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      // Poor error handling - just printing
      print('Error: $e');
    }
  }

  // Missing return type
  static postData(String endpoint, Map<String, dynamic> data) async {
    print('Posting to: $endpoint');
    print('Data: $data'); // Potentially logging sensitive data
    
    // No error handling
    final response = await http.post(
      Uri.parse('$BASE_URL/$endpoint'),
      body: json.encode(data),
      headers: {
        'Content-Type': 'application/json',
        'X-API-Key': API_KEY,
      },
    );
    
    return response;
  }

  // Function with potential null safety issues
  static String? parseResponse(dynamic response) {
    // No null checks
    print('Parsing response...');
    
    // Unsafe null handling
    var data = response['data'];
    return data.toString();
  }
}
