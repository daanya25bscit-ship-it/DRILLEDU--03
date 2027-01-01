import 'package:flutter_test/flutter_test.dart';

import 'package:drilledu/data/sample_drill_topics.dart';
import 'package:drilledu/data/sample_quiz_questions.dart';

void main() {
  test('contains 6 populated safety drill topics', () {
    expect(sampleDrillTopics.length, 6);
    for (final topic in sampleDrillTopics) {
      expect(topic.summary, isNotEmpty);
      expect(topic.prevention, isNotEmpty);
      expect(topic.readinessSteps, isNotEmpty);
      expect(topic.actions, isNotEmpty);
      expect(topic.keyPoints, isNotEmpty);
      expect(topic.refs, isNotEmpty);
    }
  });

  test('quiz questions have valid options and index', () {
    expect(sampleQuizQuestions.length, greaterThanOrEqualTo(9));
    for (final q in sampleQuizQuestions) {
      expect(q.options.length, 4);
      expect(q.correctOptionIndex, inInclusiveRange(0, 3));
      expect(q.explanation, isNotEmpty);
    }
  });
}
