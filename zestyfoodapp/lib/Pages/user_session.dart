/*import 'package:shared_preferences/shared_preferences.dart';

class UserSession {
  static final UserSession _instance = UserSession._internal();
  factory UserSession() => _instance;
  UserSession._internal();

  String? _userEmail;
  String? _userName;
  String? _userId;
  bool _isLoggedIn = false;
  late SharedPreferences _prefs;

  // Initialize shared preferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _loadSession();
  }

  // Load saved session
  void _loadSession() {
    _userEmail = _prefs.getString('userEmail');
    _userName = _prefs.getString('userName');
    _userId = _prefs.getString('userId');
    _isLoggedIn = _prefs.getBool('isLoggedIn') ?? false;
  }

  // Getters
  String? get userEmail => _userEmail;
  String? get userName => _userName;
  String? get userId => _userId;
  bool get isLoggedIn => _isLoggedIn;

  // Login method
  Future<void> login({
    required String email,
    required String name,
    String? userId,
  }) async {
    _userEmail = email;
    _userName = name;
    _userId = userId ?? DateTime.now().millisecondsSinceEpoch.toString();
    _isLoggedIn = true;

    await _prefs.setString('userEmail', email);
    await _prefs.setString('userName', name);
    await _prefs.setString('userId', _userId!);
    await _prefs.setBool('isLoggedIn', true);
  }

  // Logout method
  Future<void> logout() async {
    _userEmail = null;
    _userName = null;
    _userId = null;
    _isLoggedIn = false;

    await _prefs.remove('userEmail');
    await _prefs.remove('userName');
    await _prefs.remove('userId');
    await _prefs.remove('isLoggedIn');
  }

  // Update user info
  Future<void> updateUserInfo({String? name, String? email}) async {
    if (name != null) {
      _userName = name;
      await _prefs.setString('userName', name);
    }
    if (email != null) {
      _userEmail = email;
      await _prefs.setString('userEmail', email);
    }
  }
}
*/
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class UserSession {
  static final UserSession _instance = UserSession._internal();
  factory UserSession() => _instance;
  UserSession._internal();

  String? _userEmail;
  String? _userName;
  String? _userId;
  bool _isLoggedIn = false;
  late SharedPreferences _prefs;

  // Initialize shared preferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _loadSession();
  }

  // Load saved session
  void _loadSession() {
    _userEmail = _prefs.getString('userEmail');
    _userName = _prefs.getString('userName');
    _userId = _prefs.getString('userId');
    _isLoggedIn = _prefs.getBool('isLoggedIn') ?? false;
  }

  // Getters
  String? get userEmail => _userEmail;
  String? get userName => _userName;
  String? get userId => _userId;
  bool get isLoggedIn => _isLoggedIn;

  // Register a new user
  Future<bool> register({
    required String email,
    required String name,
    required String password,
  }) async {
    // Check if user already exists
    List<Map<String, String>> registeredUsers = await _getRegisteredUsers();
    if (registeredUsers.any((user) => user['email'] == email)) {
      return false; // User already exists
    }

    // Add new user to the list
    String userId = DateTime.now().millisecondsSinceEpoch.toString();
    registeredUsers.add({
      'email': email,
      'name': name,
      'password': password, // Store password (not secure for production)
      'userId': userId,
    });

    // Save updated user list
    await _prefs.setString('registeredUsers', jsonEncode(registeredUsers));

    // Log in the new user
    await login(email: email, name: name, userId: userId);
    return true;
  }

  // Login method
  Future<bool> login({
    required String email,
    required String name,
    String? userId,
  }) async {
    _userEmail = email;
    _userName = name;
    _userId = userId ?? DateTime.now().millisecondsSinceEpoch.toString();
    _isLoggedIn = true;

    await _prefs.setString('userEmail', email);
    await _prefs.setString('userName', name);
    await _prefs.setString('userId', _userId!);
    await _prefs.setBool('isLoggedIn', true);
    return true;
  }

  // Verify login credentials
  Future<bool> verifyLogin({
    required String email,
    required String password,
  }) async {
    List<Map<String, String>> registeredUsers = await _getRegisteredUsers();
    final user = registeredUsers.firstWhere(
      (user) => user['email'] == email && user['password'] == password,
      orElse: () => {},
    );
    if (user.isNotEmpty) {
      await login(
        email: user['email']!,
        name: user['name']!,
        userId: user['userId'],
      );
      return true;
    }
    return false;
  }

  // Get list of registered users
  Future<List<Map<String, String>>> _getRegisteredUsers() async {
    String? usersJson = _prefs.getString('registeredUsers');
    if (usersJson != null) {
      List<dynamic> decoded = jsonDecode(usersJson);
      return decoded.map((user) => Map<String, String>.from(user)).toList();
    }
    return [];
  }

  // Logout method
  Future<void> logout() async {
    _userEmail = null;
    _userName = null;
    _userId = null;
    _isLoggedIn = false;

    await _prefs.remove('userEmail');
    await _prefs.remove('userName');
    await _prefs.remove('userId');
    await _prefs.remove('isLoggedIn');
  }

  // Update user info
  Future<void> updateUserInfo({String? name, String? email}) async {
    if (name != null) {
      _userName = name;
      await _prefs.setString('userName', name);
    }
    if (email != null) {
      _userEmail = email;
      await _prefs.setString('userEmail', email);
    }

    // Update registered users list if email or name changes
    if (email != null || name != null) {
      List<Map<String, String>> registeredUsers = await _getRegisteredUsers();
      final index = registeredUsers.indexWhere((user) => user['userId'] == _userId);
      if (index != -1) {
        if (email != null) registeredUsers[index]['email'] = email;
        if (name != null) registeredUsers[index]['name'] = name;
        await _prefs.setString('registeredUsers', jsonEncode(registeredUsers));
      }
    }
  }
}