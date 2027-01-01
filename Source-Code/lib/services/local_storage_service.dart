import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_profile.dart';

class LocalStorageService {
  static const String _bookmarksKey = 'drilledu_bookmarks_json';
  static const String _bestScoresKey = 'drilledu_scores_json';
  static const String _sessionKey = 'drilledu_session_json';

  Future<Set<String>> loadBookmarks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_bookmarksKey);
      if (raw == null || raw.isEmpty) return {};
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded.map((e) => e.toString()).toSet();
    } catch (_) {
      return {};
    }
  }

  Future<void> saveBookmarks(Set<String> bookmarks) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_bookmarksKey, jsonEncode(bookmarks.toList()));
    } catch (_) {
      // Ignore storage write errors to keep UI responsive offline.
    }
  }

  Future<Map<String, int>> loadBestScores() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_bestScoresKey);
      if (raw == null || raw.isEmpty) return {};
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((key, value) => MapEntry(key, (value as num).toInt()));
    } catch (_) {
      return {};
    }
  }

  Future<void> saveBestScores(Map<String, int> scores) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_bestScoresKey, jsonEncode(scores));
    } catch (_) {
      // Ignore storage write errors to keep UI responsive offline.
    }
  }

  Future<({bool isLoggedIn, UserProfile? user})> loadSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_sessionKey);
      if (raw == null || raw.isEmpty) {
        return (isLoggedIn: false, user: null);
      }
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final isLoggedIn = decoded['isLoggedIn'] as bool? ?? false;
      final userJson = decoded['user'] as Map<String, dynamic>?;
      final user = userJson != null ? UserProfile.fromJson(userJson) : null;
      return (isLoggedIn: isLoggedIn, user: user);
    } catch (_) {
      return (isLoggedIn: false, user: null);
    }
  }

  Future<void> saveSession({
    required bool isLoggedIn,
    required UserProfile? user,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final payload = {
        'isLoggedIn': isLoggedIn,
        'user': user?.toJson(),
      };
      await prefs.setString(_sessionKey, jsonEncode(payload));
    } catch (_) {
      // Ignore storage write errors to keep UI responsive offline.
    }
  }

  Future<void> clearSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_sessionKey);
    } catch (_) {
      // Ignore storage write errors to keep UI responsive offline.
    }
  }
}
