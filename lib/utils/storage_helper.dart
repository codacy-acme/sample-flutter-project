import 'package:shared_preferences/shared_preferences.dart';

// Unused import
import 'dart:io';

class StorageHelper {
  // Security issue: storing sensitive data keys in plain text
  static const String PASSWORD_KEY = 'user_password';
  static const String API_TOKEN_KEY = 'api_token';
  static const String CREDIT_CARD_KEY = 'credit_card';
  
  // No return type declaration
  static getUsername() async {
    // No error handling
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('username');
  }

  // No return type
  static getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('email');
  }

  // Missing async/await handling
  static saveUsername(String username) async {
    // Using print
    print('Saving username: $username');
    
    final prefs = await SharedPreferences.getInstance();
    // No error handling for the save operation
    prefs.setString('username', username);
  }

  // No return type
  static saveEmail(String email) async {
    print('Saving email: $email');
    
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('email', email);
  }

  // Security issue: storing password in plain text
  static Future<void> savePassword(String password) async {
    print('Saving password...'); // Logging sensitive data
    
    final prefs = await SharedPreferences.getInstance();
    // Storing password without encryption
    await prefs.setString(PASSWORD_KEY, password);
  }

  // Security issue: storing credit card data
  static saveCreditCard(String cardNumber) async {
    print('Saving credit card: $cardNumber'); // Logging sensitive data
    
    final prefs = await SharedPreferences.getInstance();
    // Storing sensitive financial data without encryption
    prefs.setString(CREDIT_CARD_KEY, cardNumber);
  }
}
