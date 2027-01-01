import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_profile.dart';
import '../services/local_auth_service.dart';
import '../utils/progress_utils.dart';

class AppState extends ChangeNotifier {
  static const String _bookmarksKey = 'drilledu_bookmarks';
  static const String _bestScoresKey = 'drilledu_best_scores';

  final LocalAuthService _authService;

  final Set<String> _bookmarks = {};
  final Map<String, int> _bestScores = {};
  bool _isInitialized = false;

  AppState({LocalAuthService? authService})
      : _authService = authService ?? LocalAuthService();

  bool get isInitialized => _isInitialized;
  bool get isLoggedIn => _authService.isLoggedIn;
  UserProfile? get currentUser => _authService.currentUser;
  Set<String> get bookmarks => Set.unmodifiable(_bookmarks);
  Map<String, int> get bestScores => Map.unmodifiable(_bestScores);

  Future<void> initialize() async {
    await _authService.loadSession();
    final prefs = await SharedPreferences.getInstance();

    final savedBookmarks = prefs.getStringList(_bookmarksKey) ?? const [];
    _bookmarks
      ..clear()
      ..addAll(savedBookmarks);

    final rawScores = prefs.getString(_bestScoresKey);
    if (rawScores != null && rawScores.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawScores) as Map<String, dynamic>;
        _bestScores
          ..clear()
          ..addAll(decoded.map((k, v) => MapEntry(k, v as int? ?? 0)));
      } catch (_) {
        _bestScores.clear();
      }
    }

    _isInitialized = true;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    final success = await _authService.login(email, password);
    if (success) {
      notifyListeners();
    }
    return success;
  }

  Future<void> loginAsSampleUser() async {
    await _authService.loginAsSampleUser();
    notifyListeners();
  }

  Future<void> logout() async {
    await _authService.logout();
    notifyListeners();
  }

  bool isBookmarked(String topicId) => _bookmarks.contains(topicId);

  Future<void> toggleBookmark(String topicId) async {
    if (_bookmarks.contains(topicId)) {
      _bookmarks.remove(topicId);
    } else {
      _bookmarks.add(topicId);
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, _bookmarks.toList());
  }

  int? getBestScore(String topicId) => _bestScores[topicId];

  TopicStatus getStatusForTopic(String topicId) {
    return getTopicStatus(_bestScores[topicId]);
  }

  bool isTopicCompleted(String topicId) {
    return isCompleted(_bestScores[topicId]);
  }

  Future<void> recordQuizScore(String topicId, int correct, int total) async {
    final percent = getQuizPercentage(correct, total).round();
    final previous = _bestScores[topicId];
    if (previous == null || percent > previous) {
      _bestScores[topicId] = percent;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_bestScoresKey, jsonEncode(_bestScores));

    final user = _authService.currentUser;
    if (user != null) {
      final updatedScores = Map<String, int>.from(user.topicScores)
        ..addAll(_bestScores);
      final completedCount = updatedScores.values.where((s) => isCompleted(s)).length;
      final totalScore = updatedScores.values.fold<int>(0, (sum, s) => sum + s);
      await _authService.saveProfile(
        user.copyWith(
          completedDrills: completedCount,
          totalScore: totalScore,
          lastActiveAt: DateTime.now(),
          topicScores: updatedScores,
        ),
      );
    }

    notifyListeners();
  }
}
