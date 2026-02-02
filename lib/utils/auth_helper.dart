// Unused import
import 'dart:convert';
import 'dart:math';

class AuthHelper {
  // Security issue: hardcoded secret key
  static final String SECRET_KEY = 'my_secret_key_12345';
  
  // Security issue: hardcoded JWT secret
  static final String JWT_SECRET = 'jwt_super_secret_key_xyz';
  
  // Unused variable
  static bool _isInitialized = false;

  // No return type
  static validateToken(String token) {
    // Using print
    print('Validating token: $token');
    
    // Insecure random for security purposes
    var random = Random();
    return random.nextBool();
  }

  // Missing return type
  static generateSessionId() {
    // Insecure random for session ID - security issue
    var random = Random();
    var sessionId = random.nextInt(999999);
    
    print('Generated session: $sessionId');
    return sessionId.toString();
  }

  // Function with potential null issue
  static String? getUserRole(String userId) {
    // No null check
    print('Getting role for: $userId');
    
    // Unused variable
    var timestamp = DateTime.now();
    
    return 'user';
  }

  // Security issue: weak encryption/hashing
  static String hashPassword(String password) {
    // This is intentionally bad - just reversing the string
    // Should use proper hashing algorithm
    print('Hashing password...');
    return password.split('').reversed.join('');
  }
}
