import 'package:flutter_test/flutter_test.dart';

import 'package:drilledu/models/drill_topic.dart';

void main() {
  test('DrillTopic round-trips to/from JSON', () {
    const topic = DrillTopic(
      id: 't1',
      title: 'Fire Drill',
      category: 'Fire Safety',
      summary: 'Evacuate safely.',
      iconName: 'local_fire_department',
      estimatedMinutes: 8,
      prevention: ['Keep exits clear'],
      readinessSteps: ['Check map'],
      actions: ['Exit calmly'],
      examples: ['Lab smoke'],
      keyPoints: ['No elevators'],
      refs: ['NFPA'],
    );

    final decoded = DrillTopic.fromJson(topic.toJson());
    expect(decoded.id, topic.id);
    expect(decoded.title, topic.title);
    expect(decoded.actions, topic.actions);
    expect(decoded.refs, topic.refs);
  });
}
