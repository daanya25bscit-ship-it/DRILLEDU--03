import 'package:material_ui/material_ui.dart';

import '../models/drill_topic.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/app_button.dart';
import '../widgets/status_badge.dart';

class TopicDetailScreen extends StatelessWidget {
  final DrillTopic topic;
  final AppState appState;
  final VoidCallback onStartQuiz;
  final VoidCallback onOpenQuickRef;

  const TopicDetailScreen({
    super.key,
    required this.topic,
    required this.appState,
    required this.onStartQuiz,
    required this.onOpenQuickRef,
  });

  Widget _buildSection(String title, IconData icon, List<String> items) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: AppTheme.safetyNavy),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '• ',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.safetyOrange,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppTheme.textPrimary,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final isBookmarked = appState.isBookmarked(topic.id);
        final status = appState.getStatusForTopic(topic.id);
        final bestScore = appState.getBestScore(topic.id);

        return Scaffold(
          appBar: AppBar(
            title: Text(topic.title),
            actions: [
              IconButton(
                tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark topic',
                icon: Icon(
                  isBookmarked ? Icons.star : Icons.star_border,
                  color: isBookmarked ? AppTheme.safetyOrangeLight : Colors.white,
                ),
                onPressed: () => appState.toggleBookmark(topic.id),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  StatusBadge.fromTopicStatus(status),
                  const SizedBox(width: 8),
                  if (bestScore != null)
                    Text(
                      'Best: $bestScore%',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                topic.summary,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppTheme.textPrimary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
              _buildSection(
                'Prevention',
                Icons.verified_user_outlined,
                topic.prevention,
              ),
              _buildSection(
                'Readiness Steps',
                Icons.checklist_outlined,
                topic.readinessSteps,
              ),
              _buildSection(
                'Action Steps',
                Icons.directions_run,
                topic.actions,
              ),
              _buildSection(
                'Examples',
                Icons.lightbulb_outline,
                topic.examples,
              ),
              _buildSection(
                'Key Points',
                Icons.priority_high,
                topic.keyPoints,
              ),
              _buildSection(
                'References',
                Icons.menu_book_outlined,
                topic.refs,
              ),
              const SizedBox(height: 8),
              AppButton(
                label: 'Test Knowledge',
                icon: Icons.quiz_outlined,
                onPressed: onStartQuiz,
              ),
              const SizedBox(height: 10),
              AppButton(
                label: 'Quick Reference',
                icon: Icons.bolt,
                variant: AppButtonVariant.secondary,
                onPressed: onOpenQuickRef,
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}
