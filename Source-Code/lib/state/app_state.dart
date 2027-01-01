import 'package:flutter/foundation.dart';

import '../models/user_profile.dart';
import '../services/local_auth_service.dart';
import '../services/local_storage_service.dart';
import '../utils/progress_utils.dart';

class AppState extends ChangeNotifier {
  final LocalAuthService _authService;
  final LocalStorageService _storageService;

  final Set<String> _bookmarks = {};
  final Map<String, int> _bestScores = {};
  bool _isLoggedIn = false;
  UserProfile? _currentUser;
  bool _isInitialized = false;

  AppState({LocalAuthService? authService, LocalStorageService? storageService})
    : _authService = authService ?? LocalAuthService(),
      _storageService = storageService ?? LocalStorageService();

  bool get isInitialized => _isInitialized;
  bool get isLoggedIn => _isLoggedIn;
  UserProfile? get currentUser => _currentUser;
  Set<String> get bookmarks => Set.unmodifiable(_bookmarks);
  Map<String, int> get bestScores => Map.unmodifiable(_bestScores);

  Future<void> initialize() async {
    final savedBookmarks = await _storageService.loadBookmarks();
    _bookmarks
      ..clear()
      ..addAll(savedBookmarks);

    final savedScores = await _storageService.loadBestScores();
    _bestScores
      ..clear()
      ..addAll(savedScores);

    final session = await _storageService.loadSession();
    _isLoggedIn = session.isLoggedIn;
    _currentUser = session.user;

    _isInitialized = true;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    final success = await _authService.login(email, password);
    if (!success) return false;

    _isLoggedIn = true;
    _currentUser =
        _authService.currentUser ??
        LocalAuthService.sampleProfile.copyWith(lastActiveAt: DateTime.now());
    await _storageService.saveSession(
      isLoggedIn: _isLoggedIn,
      user: _currentUser,
    );
    notifyListeners();
    return true;
  }

  Future<void> loginAsSampleUser() async {
    await login(LocalAuthService.sampleEmail, LocalAuthService.samplePassword);
  }

  Future<void> logout() async {
    await _authService.logout();
    _isLoggedIn = false;
    _currentUser = null;
    await _storageService.clearSession();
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

    await _storageService.saveBookmarks(_bookmarks);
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

    await _storageService.saveBestScores(_bestScores);

    final user = _currentUser;
    if (user != null) {
      final updatedScores = Map<String, int>.from(user.topicScores)
        ..addAll(_bestScores);
      final completedCount = updatedScores.values
          .where((s) => isCompleted(s))
          .length;
      final totalScore = updatedScores.values.fold<int>(0, (sum, s) => sum + s);
      _currentUser = user.copyWith(
        completedDrills: completedCount,
        totalScore: totalScore,
        lastActiveAt: DateTime.now(),
        topicScores: updatedScores,
      );
      await _storageService.saveSession(
        isLoggedIn: _isLoggedIn,
        user: _currentUser,
      );
    }

    notifyListeners();
  }
}
