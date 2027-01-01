import 'package:flutter_test/flutter_test.dart';

import 'package:drilledu/utils/progress_utils.dart';

void main() {
  group('getQuizPercentage', () {
    test('returns 0 when total is zero or negative', () {
      expect(getQuizPercentage(0, 0), 0.0);
      expect(getQuizPercentage(3, -1), 0.0);
    });

    test('computes percentage accurately for normal scores', () {
      expect(getQuizPercentage(3, 4), 75.0);
      expect(getQuizPercentage(4, 4), 100.0);
      expect(getQuizPercentage(0, 4), 0.0);
    });

    test('clamps correct value within [0, total]', () {
      expect(getQuizPercentage(6, 4), 100.0);
      expect(getQuizPercentage(-2, 4), 0.0);
    });
  });

  group('formatScore', () {
    test('formats zero total safely', () {
      expect(formatScore(0, 0), '0/0 (0%)');
    });

    test('formats valid scores with rounded percentage', () {
      expect(formatScore(3, 4), '3/4 (75%)');
      expect(formatScore(2, 3), '2/3 (67%)');
      expect(formatScore(4, 4), '4/4 (100%)');
    });
  });

  group('getTopicStatus', () {
    test('returns notStarted for null or non-positive scores', () {
      expect(getTopicStatus(null), TopicStatus.notStarted);
      expect(getTopicStatus(0), TopicStatus.notStarted);
      expect(getTopicStatus(-10), TopicStatus.notStarted);
    });

    test('returns inProgress below pass threshold', () {
      expect(getTopicStatus(50), TopicStatus.inProgress);
      expect(getTopicStatus(69), TopicStatus.inProgress);
    });

    test('returns completed at or above pass threshold', () {
      expect(getTopicStatus(70), TopicStatus.completed);
      expect(getTopicStatus(100), TopicStatus.completed);
      expect(getTopicStatus(80, passThreshold: 80), TopicStatus.completed);
    });
  });

  group('isCompleted', () {
    test('matches completed status for mocked topic scores', () {
      final mockedScores = <String, int?>{
        'fire_drill': 100,
        'earthquake_drill': 50,
        'lockdown': null,
        'evacuation': 70,
      };

      expect(isCompleted(mockedScores['fire_drill']), isTrue);
      expect(isCompleted(mockedScores['earthquake_drill']), isFalse);
      expect(isCompleted(mockedScores['lockdown']), isFalse);
      expect(isCompleted(mockedScores['evacuation']), isTrue);
    });
  });
}
