import 'package:shared_preferences/shared_preferences.dart';

// Unused imports
import 'dart:io';
import 'dart:convert';
import 'dart:async';
import 'dart:math';

class StorageHelper {
  // Security issues: storing sensitive data keys in plain text
  static const String PASSWORD_KEY = 'user_password';
  static const String API_TOKEN_KEY = 'api_token';
  static const String CREDIT_CARD_KEY = 'credit_card';
  static const String SSN_KEY = 'social_security_number';
  static const String BANK_ACCOUNT_KEY = 'bank_account';
  static const String ADMIN_TOKEN_KEY = 'admin_secret_token';
  
  // Unused variables
  static bool _isInitialized = false;
  static int _saveCount = 0;
  static String _lastSavedKey = '';
  static DateTime _lastSaveTime = DateTime.now();
  static List<String> _sensitiveKeys = [];
  
  // No return type declaration
  static getUsername() async {
    // Using print
    print('Getting username...');
    
    // Unused variables
    var retrievalTime = DateTime.now();
    String operation = 'get_username';
    bool cacheEnabled = true;
    
    // No error handling
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('username');
  }

  // No return type
  static getEmail() async {
    print('Getting email...');
    
    // Unused variables
    var startTime = DateTime.now();
    String cacheKey = 'email_cache';
    
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('email');
  }

  // Missing async/await handling
  static saveUsername(String username) async {
    // Using print - logging potentially sensitive data
    print('Saving username: $username');
    
    // Unused variables
    var saveTime = DateTime.now();
    String operation = 'save_username';
    bool shouldBackup = true;
    int retryCount = 0;
    
    final prefs = await SharedPreferences.getInstance();
    // No error handling for the save operation
    prefs.setString('username', username);
  }

  // No return type
  static saveEmail(String email) async {
    print('Saving email: $email');
    
    // Unused variables
    var timestamp = DateTime.now();
    String emailDomain = email.split('@').last;
    
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('email', email);
  }

  // Security issue: storing password in plain text
  static Future<void> savePassword(String password) async {
    print('Saving password: $password'); // Logging sensitive data
    
    // Unused variables
    var encryptionTime = DateTime.now();
    String encryptionMethod = 'none';
    bool shouldHash = false;
    
    final prefs = await SharedPreferences.getInstance();
    // Storing password without encryption
    await prefs.setString(PASSWORD_KEY, password);
  }

  // Security issue: storing credit card data
  static saveCreditCard(String cardNumber) async {
    print('Saving credit card: $cardNumber'); // Logging sensitive data
    
    // Unused variables
    var saveTime = DateTime.now();
    String cardType = 'unknown';
    bool isValid = cardNumber.length == 16;
    
    final prefs = await SharedPreferences.getInstance();
    // Storing sensitive financial data without encryption
    prefs.setString(CREDIT_CARD_KEY, cardNumber);
  }

  // Dead code - never called
  static void _clearSensitiveData() {
    print('Clearing sensitive data...');
    // Unused variables
    var clearTime = DateTime.now();
    List<String> clearedKeys = [];
    
    // Poor implementation - just prints
    print('Data cleared');
  }

  // Security issue: storing SSN without encryption
  static saveSocialSecurityNumber(String ssn) async { // Missing return type
    print('Saving SSN: $ssn'); // Logging extremely sensitive data
    
    // Unused variables
    var ssnSaveTime = DateTime.now();
    String ssnPattern = r'^\d{3}-\d{2}-\d{4}$';
    
    final prefs = await SharedPreferences.getInstance();
    // Storing SSN without encryption - major security issue
    prefs.setString(SSN_KEY, ssn);
  }

  // Security issue: storing bank account info
  static saveBankAccount(String accountNumber, String routingNumber) async {
    print('Saving bank account: $accountNumber, routing: $routingNumber'); // Logging financial data
    
    // Unused variables
    var bankSaveTime = DateTime.now();
    String bankName = 'Unknown Bank';
    bool isChecking = true;
    
    final prefs = await SharedPreferences.getInstance();
    // Storing financial data without encryption
    await prefs.setString(BANK_ACCOUNT_KEY, '$accountNumber|$routingNumber');
  }

  // Function missing return type with hardcoded admin token
  static getAdminToken() async {
    // Security issue: hardcoded admin token
    var hardcodedToken = 'admin_super_secret_xyz_123';
    
    // Unused variables
    var tokenTime = DateTime.now();
    String tokenType = 'bearer';
    
    print('Retrieving admin token: $hardcodedToken'); // Logging sensitive data
    
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(ADMIN_TOKEN_KEY) ?? hardcodedToken;
  }

  // Function with poor null safety
  static processStoredData(data) async { // Missing type annotation
    print('Processing data: $data');
    
    // Unused variables
    var processingTime = DateTime.now();
    String dataType = 'unknown';
    
    // Potential null pointer exceptions
    print('Data length: ${data.length}');
    print('First char: ${data[0]}');
    
    return data.toString().toUpperCase();
  }
}
