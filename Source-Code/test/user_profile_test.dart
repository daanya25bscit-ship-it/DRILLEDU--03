import 'package:flutter_test/flutter_test.dart';

import 'package:drilledu/models/user_profile.dart';

void main() {
  test('UserProfile copyWith and JSON round-trip work', () {
    final profile = UserProfile.defaultProfile().copyWith(
      displayName: 'Test Trainee',
      completedDrills: 3,
      totalScore: 270,
      topicScores: const {'fire_drill': 90},
    );

    final decoded = UserProfile.fromJson(profile.toJson());
    expect(decoded.displayName, 'Test Trainee');
    expect(decoded.completedDrills, 3);
    expect(decoded.totalScore, 270);
    expect(decoded.topicScores['fire_drill'], 90);
  });
}
