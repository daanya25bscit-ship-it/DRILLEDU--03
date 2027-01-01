import 'package:material_ui/material_ui.dart';

import '../data/sample_quiz_questions.dart';
import '../models/drill_topic.dart';
import '../models/quiz_question.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/progress_utils.dart';
import '../widgets/app_button.dart';

class QuizScreen extends StatefulWidget {
  final DrillTopic topic;
  final AppState appState;

  const QuizScreen({
    super.key,
    required this.topic,
    required this.appState,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final List<QuizQuestion> _questions;
  int _currentIndex = 0;
  int? _selectedOption;
  bool _answered = false;
  int _correctCount = 0;
  bool _finished = false;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _questions = sampleQuizQuestions
        .where((q) => q.topicId == widget.topic.id)
        .toList();
  }

  void _submitAnswer() {
    if (_selectedOption == null || _answered) return;
    final current = _questions[_currentIndex];
    setState(() {
      _answered = true;
      if (_selectedOption == current.correctOptionIndex) {
        _correctCount++;
      }
    });
  }

  Future<void> _nextQuestion() async {
    if (_isSubmitting) return;
    if (_currentIndex + 1 < _questions.length) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _answered = false;
      });
    } else {
      setState(() => _isSubmitting = true);
      await widget.appState.recordQuizScore(
        widget.topic.id,
        _correctCount,
        _questions.length,
      );
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _finished = true;
      });
    }
  }

  void _retryQuiz() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _answered = false;
      _correctCount = 0;
      _finished = false;
      _isSubmitting = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text('${widget.topic.title} Quiz')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.quiz_outlined,
                  size: 48,
                  color: AppTheme.textSecondary,
                ),
                const SizedBox(height: 12),
                const Text(
                  'No quiz questions are available for this topic yet.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 20),
                AppButton(
                  label: 'Back to Topic',
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (_finished) {
      final scoreText = formatScore(_correctCount, _questions.length);
      final passed = isCompleted(
        getQuizPercentage(_correctCount, _questions.length).round(),
      );
      return Scaffold(
        appBar: AppBar(title: Text('${widget.topic.title} Results')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                passed ? Icons.check_circle : Icons.refresh,
                size: 64,
                color: passed ? AppTheme.safetyGreen : AppTheme.safetyOrange,
              ),
              const SizedBox(height: 16),
              Text(
                passed ? 'Great job!' : 'Keep practicing',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.safetyNavy,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Score: $scoreText',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 24),
              AppButton(
                label: 'Retry',
                icon: Icons.refresh,
                onPressed: _retryQuiz,
              ),
              const SizedBox(height: 12),
              AppButton(
                label: 'Back to Topic',
                variant: AppButtonVariant.secondary,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      );
    }

    final question = _questions[_currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: Text('Question ${_currentIndex + 1} of ${_questions.length}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              question.question,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(question.options.length, (index) {
              final isSelected = _selectedOption == index;
              final isCorrect = index == question.correctOptionIndex;
              Color borderColor = AppTheme.borderGrey;
              Color bgColor = AppTheme.surfaceWhite;

              if (_answered) {
                if (isCorrect) {
                  borderColor = AppTheme.safetyGreen;
                  bgColor = AppTheme.statusSafeBg;
                } else if (isSelected) {
                  borderColor = AppTheme.safetyRed;
                  bgColor = AppTheme.statusDangerBg;
                }
              } else if (isSelected) {
                borderColor = AppTheme.safetyNavy;
                bgColor = AppTheme.statusInfoBg;
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: _answered
                      ? null
                      : () => setState(() => _selectedOption = index),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: borderColor, width: 1.5),
                    ),
                    child: Text(
                      question.options[index],
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ),
                ),
              );
            }),
            if (_answered) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.statusInfoBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  question.explanation,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppTheme.safetyNavy,
                  ),
                ),
              ),
            ],
            const Spacer(),
            AppButton(
              label: _answered
                  ? (_currentIndex + 1 < _questions.length
                      ? 'Next Question'
                      : 'Finish Quiz')
                  : 'Submit Answer',
              isLoading: _isSubmitting,
              onPressed: _answered
                  ? (_isSubmitting ? null : _nextQuestion)
                  : (_selectedOption != null ? _submitAnswer : null),
            ),
          ],
        ),
      ),
    );
  }
}
