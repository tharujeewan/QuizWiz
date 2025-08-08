import 'package:flutter/foundation.dart';
import 'package:quiz_app/models/user_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

enum AuthStatus { checking, authenticated, unauthenticated }

class AuthProvider with ChangeNotifier {
  User? _user;
  String? _token;
  bool _isLoading = false;
  AuthStatus _status = AuthStatus.checking;

  final String baseUrl = "http://192.168.74.152:5000/api";

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _token != null;
  AuthStatus get status => _status;

  // ───── LOGIN ─────
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'email': email, 'password': password}),
      );

      final responseData = json.decode(response.body);
      if (response.statusCode == 200 && responseData['token'] != null) {
        _token = responseData['token'];
        _user = User(
          id: responseData['user']['id'].toString(),
          name: responseData['user']['name'],
          email: responseData['user']['email'],
          score: responseData['user']['score'] ?? 0,
          quizzesTaken: responseData['user']['quizzesTaken'] ?? 0,
        );
        await _saveAuthData();
        _status = AuthStatus.authenticated;
        notifyListeners();
        return true;
      }
    } catch (e) {
      if (kDebugMode) print("Login error: $e");
    }

    _setAuthFailed();
    return false;
  }

  // ───── SIGNUP ─────
  Future<bool> signup(String name, String email, String password) async {
    _setLoading(true);
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/signup'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'name': name, 'email': email, 'password': password}),
      );

      final responseData = json.decode(response.body);
      if (response.statusCode == 201 && responseData['token'] != null) {
        _token = responseData['token'];
        _user = User(
          id: responseData['user']['id'].toString(),
          name: responseData['user']['name'],
          email: responseData['user']['email'],
          score: responseData['user']['score'] ?? 0,
          quizzesTaken: responseData['user']['quizzesTaken'] ?? 0,
        );
        await _saveAuthData();
        _status = AuthStatus.authenticated;
        notifyListeners();
        return true;
      }
    } catch (e) {
      if (kDebugMode) print("Signup error: $e");
    }

    _setAuthFailed();
    return false;
  }

  // ───── CHECK AUTH STATUS ─────
  Future<void> checkAuthStatus() async {
    _status = AuthStatus.checking;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    final userData = prefs.getString('userData');

    if (token != null && userData != null) {
      final data = json.decode(userData) as Map<String, dynamic>;
      _token = token;
      _user = User(
        id: data['id'],
        name: data['name'],
        email: data['email'],
        score: data['score'] ?? 0,
        quizzesTaken: data['quizzesTaken'] ?? 0,
      );
      _status = AuthStatus.authenticated;
    } else {
      _status = AuthStatus.unauthenticated;
    }

    notifyListeners();
  }

  // ───── LOGOUT ─────
  Future<void> logout() async {
    _user = null;
    _token = null;
    _status = AuthStatus.unauthenticated;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('userData');

    notifyListeners();
  }

  // ───── SAVE AUTH DATA LOCALLY ─────
  Future<void> _saveAuthData() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = json.encode({
      'id': _user!.id,
      'name': _user!.name,
      'email': _user!.email,
      'score': _user!.score,
      'quizzesTaken': _user!.quizzesTaken,
    });
    await prefs.setString('token', _token!);
    await prefs.setString('userData', userData);
  }

  // ───── UPDATE USER SCORE ─────
  Future<void> updateUserScore(int newScore, int quizzesTaken) async {
    if (_user != null) {
      _user = User(
        id: _user!.id,
        name: _user!.name,
        email: _user!.email,
        score: newScore,
        quizzesTaken: quizzesTaken,
      );
      await _saveAuthData();
      notifyListeners();
    }
  }

  // ───── SET LOADING ─────
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // ───── AUTH FAIL HANDLER ─────
  void _setAuthFailed() {
    _token = null;
    _user = null;
    _status = AuthStatus.unauthenticated;
    _setLoading(false);
    notifyListeners();
  }
}
