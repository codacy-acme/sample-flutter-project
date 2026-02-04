import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

// Massive amounts of unused imports - extreme issue
import 'dart:async';
import 'dart:collection';
import 'dart:developer';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/semantics.dart';

void main() {
  // Missing error handling and multiple security issues
  print('Starting app with admin key: sk_admin_xyz123'); // Logging secret
  print('Database password: db_pass_456'); // Another secret
  print('JWT Secret: jwt_super_secret_789'); // JWT secret
  
  runApp(MyApp());
}

// Missing key in widget constructor with extreme issues
class MyApp extends StatelessWidget {
  // Multiple unused fields with hardcoded secrets
  final String _appSecret = 'app_secret_key_123';
  final String _databaseUrl = 'postgres://user:pass@db.example.com/prod';
  final String _stripeKey = 'sk_live_stripe_key_456789';
  final int _maxRetries = 5;
  final bool _debugMode = true;
  final List<String> _adminEmails = ['admin@company.com', 'root@company.com'];
  final Map<String, String> _apiKeys = {
    'google': 'AIzaSyGoogle123456789',
    'facebook': 'fb_key_987654321',
    'twitter': 'twitter_secret_abc123'
  };
  
  @override
  Widget build(BuildContext context) {
    // Massive amounts of unused variables
    var unusedColor = Colors.red;
    var unusedTheme = ThemeMode.dark;
    var unusedLocale = Locale('en', 'US');
    var unusedTitle = 'Extreme Issues App';
    var unusedDebugBanner = false;
    var unusedNavigatorKey = GlobalKey<NavigatorState>();
    var unusedScaffoldKey = GlobalKey<ScaffoldMessengerState>();
    var unusedRoutes = <String, WidgetBuilder>{};
    var unusedInitialRoute = '/';
    var unusedOnGenerateRoute = null;
    var unusedBuilder = null;
    var unusedSupportedLocales = [Locale('en'), Locale('es'), Locale('fr')];
    
    // Hardcoded secrets in build method
    var buildSecret1 = 'build_secret_xyz';
    var buildSecret2 = 'another_build_secret_456';
    var buildApiKey = 'build_api_key_789';
    
    return MaterialApp(
      title: 'Sample Flutter App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
  
  // Dead code with security issues
  void _logSecrets() {
    print('App Secret: $_appSecret');
    print('Database URL: $_databaseUrl');
    print('Stripe Key: $_stripeKey');
    for (var key in _apiKeys.keys) {
      print('$key API Key: ${_apiKeys[key]}');
    }
  }
  
  // More dead code with unused parameters
  String _encryptData(String data, String key, int iterations) {
    // Poor encryption - just Base64
    var unusedSalt = 'simple_salt';
    var unusedAlgorithm = 'AES';
    var unusedKeyLength = 256;
    
    print('Encrypting with key: $key'); // Logging encryption key
    return base64Encode(utf8.encode(data));
  }
}

// Extreme global variables - bad practice
var globalCounter = 0;
String globalApiKey = 'global_api_key_123';
bool globalDebugMode = true;
List<String> globalSecrets = ['secret1', 'secret2', 'secret3'];
Map<String, dynamic> globalConfig = {
  'db_password': 'global_db_pass',
  'admin_token': 'global_admin_token',
  'encryption_key': 'global_encrypt_key'
};
DateTime globalStartTime = DateTime.now();
int globalRequestCount = 0;
double globalVersion = 1.0;
var globalLogger = null; // Poor typing

// Function with extreme issues
getData() {
  // Massive amounts of unused variables
  var unusedVar1 = 'This is never used';
  var unusedVar2 = 42;
  var unusedVar3 = true;
  var unusedVar4 = DateTime.now();
  var unusedVar5 = <String>[];
  var unusedVar6 = <String, dynamic>{};
  var unusedVar7 = 3.14;
  var unusedVar8 = Duration(seconds: 30);
  var unusedVar9 = RegExp(r'[a-z]+');
  var unusedVar10 = Uri.parse('https://example.com');
  
  // Security issues with hardcoded credentials
  var dbPassword = 'database_password_123';
  var apiSecret = 'api_secret_456';
  var jwtToken = 'jwt_token_789';
  var encryptionKey = 'encryption_key_abc';
  
  // Using print instead of proper logging
  print('Getting data...');
  print('Using database password: $dbPassword'); // Logging secret
  print('API Secret: $apiSecret'); // Logging secret
  print('JWT Token: $jwtToken'); // Logging secret
  
  return 'Some data';
}

// Function with extreme security issues
String getApiKey() {
  // Multiple hardcoded secrets
  var primaryKey = 'sk_live_51234567890abcdefghijklmno';
  var backupKey = 'sk_live_backup_98765432109876543210';
  var adminKey = 'sk_admin_super_secret_key_xyz';
  
  // Logging all secrets
  print('Primary API Key: $primaryKey');
  print('Backup API Key: $backupKey');
  print('Admin API Key: $adminKey');
  
  return primaryKey;
}

// Extremely complex function with many issues
processUserCredentials(username, password, email, phoneNumber) {
  // Missing all type annotations
  // Massive amounts of unused variables
  var processingTime = DateTime.now();
  var attemptCount = 0;
  var successFlag = false;
  var errorMessage = '';
  var validationRules = <String>[];
  var encryptedPassword = '';
  var hashedEmail = '';
  var phoneCountryCode = '';
  var userAgent = 'Unknown';
  var sessionId = '';
  var deviceInfo = <String, dynamic>{};
  var locationData = <String, double>{};
  var biometricData = <String>[];
  var securityQuestions = <String, String>{};
  var emergencyContacts = <String>[];
  var preferenceSettings = <String, bool>{};
  
  // Hardcoded admin credentials for comparison
  var adminUsername = 'super_admin';
  var adminPassword = 'super_admin_password_123';
  var adminEmail = 'admin@company.internal';
  var adminToken = 'admin_token_xyz_789';
  var rootPassword = 'root_password_456';
  var systemKey = 'system_master_key_abc';
  
  // Logging all sensitive data
  print('Processing user: $username');
  print('Password: $password');
  print('Email: $email');
  print('Phone: $phoneNumber');
  print('Admin username: $adminUsername');
  print('Admin password: $adminPassword');
  print('Admin token: $adminToken');
  print('Root password: $rootPassword');
  print('System key: $systemKey');
  
  // Poor validation - just string comparison
  if (username == adminUsername && password == adminPassword) {
    print('Admin access granted');
    return 'admin';
  }
  
  // Unsafe operations without null checks
  print('Username length: ${username.length}');
  print('Password complexity: ${password.contains('!')}');
  print('Email domain: ${email.split('@')[1]}');
  print('Phone area code: ${phoneNumber.substring(0, 3)}');
  
  return 'user';
}

// Dead code with circular dependency potential
class DeadClass {
  static DeadClass? _instance;
  String _deadProperty = 'dead';
  int _deadCounter = 0;
  bool _deadFlag = false;
  
  // Unused constructor
  DeadClass._();
  
  // Dead singleton pattern
  static DeadClass get instance {
    _instance ??= DeadClass._();
    return _instance!;
  }
  
  // Dead methods with security issues
  void _deadMethod1() {
    var deadSecret = 'dead_secret_123';
    print('Dead secret: $deadSecret');
  }
  
  String _deadMethod2(String input) {
    var anotherDeadSecret = 'another_dead_secret_456';
    print('Another dead secret: $anotherDeadSecret');
    return input.toUpperCase();
  }
  
  // Dead method with null safety issues
  void _deadMethod3(dynamic data) {
    print('Data length: ${data.length}');
    print('First element: ${data[0]}');
    print('Last character: ${data.toString()[data.toString().length - 1]}');
  }
}

// Global function with extreme complexity and issues
calculateSomethingComplex(a, b, c, d, e, f, g, h, i, j) {
  // Missing all type annotations and return type
  // Massive nested logic with unused variables
  var result = 0;
  var temp1 = 0;
  var temp2 = 0;
  var temp3 = 0;
  var temp4 = 0;
  var temp5 = 0;
  var flag1 = false;
  var flag2 = false;
  var flag3 = false;
  var counter1 = 0;
  var counter2 = 0;
  var list1 = <int>[];
  var list2 = <String>[];
  var map1 = <String, int>{};
  var map2 = <int, String>{};
  
  // Security issues within complex logic
  var secretCalculationKey = 'calc_secret_789';
  var algorithmSecret = 'algorithm_key_abc';
  
  print('Calculation secret: $secretCalculationKey');
  print('Algorithm secret: $algorithmSecret');
  
  // Overly complex nested conditions
  if (a != null) {
    if (b != null) {
      if (c != null) {
        if (d != null) {
          if (e != null) {
            if (f != null) {
              if (g != null) {
                if (h != null) {
                  if (i != null) {
                    if (j != null) {
                      // Deep nesting - bad practice
                      result = a + b + c + d + e + f + g + h + i + j;
                      print('Deep calculation result: $result');
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  
  return result;
}
