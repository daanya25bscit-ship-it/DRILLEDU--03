/// Completion state for a safety drill topic.
enum TopicStatus { notStarted, inProgress, completed }

/// Returns the quiz percentage (0-100). Returns 0 if [total] <= 0.
double getQuizPercentage(int correct, int total) {
  if (total <= 0) return 0.0;
  final clampedCorrect = correct.clamp(0, total);
  return (clampedCorrect / total) * 100.0;
}

/// Formats a score like "3/4 (75%)".
String formatScore(int correct, int total) {
  if (total <= 0) return '0/0 (0%)';
  final clampedCorrect = correct.clamp(0, total);
  final percent = getQuizPercentage(clampedCorrect, total).round();
  return '$clampedCorrect/$total ($percent%)';
}

/// Determines a topic's completion status from its saved percentage score.
TopicStatus getTopicStatus(int? scorePercent, {int passThreshold = 70}) {
  if (scorePercent == null || scorePercent <= 0) {
    return TopicStatus.notStarted;
  }
  if (scorePercent >= passThreshold) {
    return TopicStatus.completed;
  }
  return TopicStatus.inProgress;
}

/// Returns true if the saved score meets or exceeds [passThreshold].
bool isCompleted(int? scorePercent, {int passThreshold = 70}) {
  return getTopicStatus(scorePercent, passThreshold: passThreshold) ==
      TopicStatus.completed;
}
