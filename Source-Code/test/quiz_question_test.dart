import 'package:flutter_test/flutter_test.dart';

import 'package:drilledu/models/quiz_question.dart';

void main() {
  test('QuizQuestion round-trips to/from JSON', () {
    const question = QuizQuestion(
      id: 'q1',
      topicId: 'fire_drill',
      question: 'What should you do first?',
      options: ['A', 'B', 'C', 'D'],
      correctOptionIndex: 1,
      explanation: 'B is correct.',
    );

    final decoded = QuizQuestion.fromJson(question.toJson());
    expect(decoded.id, question.id);
    expect(decoded.topicId, question.topicId);
    expect(decoded.correctOptionIndex, 1);
    expect(decoded.options.length, 4);
  });
}
