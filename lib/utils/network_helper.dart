import 'package:http/http.dart' as http;
import 'dart:convert';

// Unused imports
import 'dart:io';
import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

class NetworkHelper {
  // Security issues: hardcoded API endpoints and credentials
  static final String BASE_URL = 'https://api.example.com';
  static final String API_KEY = 'AIzaSyD1234567890abcdefghijklmno';
  static final String SECRET_TOKEN = 'secret_token_12345';
  static final String ADMIN_ENDPOINT = 'https://admin.example.com/api';
  static final String DB_API_KEY = 'db_key_xyz_789';
  
  // Unused variables
  static int _requestCount = 0;
  static String _lastEndpoint = '';
  static DateTime _lastRequest = DateTime.now();
  static bool _isConnected = false;
  static List<String> _failedRequests = [];

  // No return type
  static fetchData(String endpoint) async {
    // Using print - logging potentially sensitive data
    print('Fetching from: $endpoint');
    print('Using API key: $API_KEY'); // Logging sensitive data
    
    // Unused variables
    var startTime = DateTime.now();
    String requestId = 'req_${DateTime.now().millisecondsSinceEpoch}';
    int timeout = 30000;
    bool retryOnFailure = true;
    
    try {
      // Security issue: no SSL certificate validation
      final response = await http.get(
        Uri.parse('$BASE_URL/$endpoint'),
        headers: {
          'Authorization': 'Bearer $API_KEY', // Hardcoded API key
          'X-Secret': SECRET_TOKEN, // Another hardcoded secret
        },
      );
      
      // No proper status code checking
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      // Poor error handling - just printing
      print('Error: $e');
      print('API Key used: $API_KEY'); // Logging sensitive data in error
    }
  }

  // Missing return type
  static postData(String endpoint, Map<String, dynamic> data) async {
    print('Posting to: $endpoint');
    print('Data: $data'); // Potentially logging sensitive data
    print('Secret token: $SECRET_TOKEN'); // Logging sensitive data
    
    // Unused variables
    var postTime = DateTime.now();
    String userAgent = 'MyApp/1.0';
    int maxRetries = 3;
    
    // No error handling
    final response = await http.post(
      Uri.parse('$BASE_URL/$endpoint'),
      body: json.encode(data),
      headers: {
        'Content-Type': 'application/json',
        'X-API-Key': API_KEY,
        'X-DB-Key': DB_API_KEY, // Another hardcoded key
      },
    );
    
    return response;
  }

  // Function with potential null safety issues
  static String? parseResponse(dynamic response) {
    // No null checks
    print('Parsing response...');
    print('Response data: $response'); // Potentially logging sensitive data
    
    // Unused variables
    var parseTime = DateTime.now();
    String responseType = 'json';
    
    // Unsafe null handling
    var data = response['data'];
    var metadata = response['metadata'];
    return data.toString();
  }

  // Dead code - never called
  static void _logRequest(String endpoint, Map<String, dynamic> data) {
    print('Request to: $endpoint');
    print('Request data: $data'); // Logging sensitive data
    // Unused variables
    var logTime = DateTime.now();
    String logLevel = 'INFO';
    
    _requestCount++;
  }

  // Function missing return type with security issues
  static uploadFile(String filePath) async {
    print('Uploading file: $filePath');
    // Unused variables
    var uploadTime = DateTime.now();
    String uploadEndpoint = '/upload';
    int maxFileSize = 10000000; // 10MB
    
    // Security issue: no file validation
    var file = File(filePath);
    // Poor error handling
    var fileContent = await file.readAsBytes();
    
    return 'File uploaded successfully';
  }

  // Function with hardcoded database connection
  static connectToDatabase() { // Missing return type
    // Security issues: hardcoded database credentials
    var dbHost = 'prod-database.example.com';
    var dbUser = 'root';
    var dbPassword = 'admin123'; // Hardcoded password
    var dbPort = 5432;
    
    // Unused variables
    var connectionTime = DateTime.now();
    String connectionString = 'postgresql://$dbUser:$dbPassword@$dbHost:$dbPort/myapp';
    bool useSSL = false;
    
    print('Connecting to database: $connectionString'); // Logging sensitive data
    return connectionString;
  }
}
