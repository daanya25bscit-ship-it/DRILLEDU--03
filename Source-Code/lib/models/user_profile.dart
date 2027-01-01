class UserProfile {
  final String id;
  final String displayName;
  final String role;
  final int completedDrills;
  final int totalScore;
  final int streakDays;
  final DateTime lastActiveAt;
  final Map<String, int> topicScores;

  const UserProfile({
    required this.id,
    required this.displayName,
    this.role = 'Trainee',
    this.completedDrills = 0,
    this.totalScore = 0,
    this.streakDays = 0,
    required this.lastActiveAt,
    this.topicScores = const {},
  });

  factory UserProfile.defaultProfile() {
    return UserProfile(
      id: 'local_user',
      displayName: 'Safety Trainee',
      lastActiveAt: DateTime.now(),
    );
  }

  UserProfile copyWith({
    String? id,
    String? displayName,
    String? role,
    int? completedDrills,
    int? totalScore,
    int? streakDays,
    DateTime? lastActiveAt,
    Map<String, int>? topicScores,
  }) {
    return UserProfile(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      completedDrills: completedDrills ?? this.completedDrills,
      totalScore: totalScore ?? this.totalScore,
      streakDays: streakDays ?? this.streakDays,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
      topicScores: topicScores ?? this.topicScores,
    );
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    final rawScores = json['topicScores'] as Map<String, dynamic>? ?? const {};
    return UserProfile(
      id: json['id'] as String? ?? 'local_user',
      displayName: json['displayName'] as String? ?? 'Safety Trainee',
      role: json['role'] as String? ?? 'Trainee',
      completedDrills: json['completedDrills'] as int? ?? 0,
      totalScore: json['totalScore'] as int? ?? 0,
      streakDays: json['streakDays'] as int? ?? 0,
      lastActiveAt: json['lastActiveAt'] != null
          ? DateTime.tryParse(json['lastActiveAt'] as String) ?? DateTime.now()
          : DateTime.now(),
      topicScores: rawScores.map(
        (key, value) => MapEntry(key, value as int? ?? 0),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'displayName': displayName,
        'role': role,
        'completedDrills': completedDrills,
        'totalScore': totalScore,
        'streakDays': streakDays,
        'lastActiveAt': lastActiveAt.toIso8601String(),
        'topicScores': topicScores,
      };
}
