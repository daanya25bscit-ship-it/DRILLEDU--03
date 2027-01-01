import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_profile.dart';

class LocalAuthService {
  static const String _sessionKey = 'drilledu_logged_in';
  static const String _profileKey = 'drilledu_user_profile';

  // Hardcoded sample account for offline demo login (no Firebase/auth backend).
  static const String sampleEmail = 'trainee@drilledu.local';
  static const String samplePassword = 'drill123';

  static final UserProfile sampleProfile = UserProfile(
    id: 'sample_trainee_01',
    displayName: 'Alex Rivera',
    role: 'Safety Trainee',
    completedDrills: 2,
    totalScore: 180,
    streakDays: 3,
    lastActiveAt: DateTime(2027, 1, 1),
    topicScores: const {
      'fire_safety': 90,
      'earthquake_response': 90,
    },
  );

  bool _isLoggedIn = false;
  UserProfile? _currentUser;

  bool get isLoggedIn => _isLoggedIn;
  UserProfile? get currentUser => _currentUser;

  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool(_sessionKey) ?? false;

    if (!_isLoggedIn) {
      _currentUser = null;
      return;
    }

    final rawProfile = prefs.getString(_profileKey);
    if (rawProfile != null && rawProfile.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawProfile) as Map<String, dynamic>;
        _currentUser = UserProfile.fromJson(decoded);
      } catch (_) {
        _currentUser = sampleProfile.copyWith(lastActiveAt: DateTime.now());
      }
    } else {
      _currentUser = sampleProfile.copyWith(lastActiveAt: DateTime.now());
    }
  }

  Future<bool> login(String email, String password) async {
    final normalizedEmail = email.trim().toLowerCase();
    if (normalizedEmail != sampleEmail || password != samplePassword) {
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    final user = _currentUser ?? sampleProfile.copyWith(lastActiveAt: DateTime.now());
    _isLoggedIn = true;
    _currentUser = user;

    await prefs.setBool(_sessionKey, true);
    await prefs.setString(_profileKey, jsonEncode(user.toJson()));
    return true;
  }

  Future<void> loginAsSampleUser() async {
    await login(sampleEmail, samplePassword);
  }

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    _currentUser = profile;
    await prefs.setString(_profileKey, jsonEncode(profile.toJson()));
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = false;
    _currentUser = null;
    await prefs.setBool(_sessionKey, false);
    await prefs.remove(_profileKey);
  }
}
