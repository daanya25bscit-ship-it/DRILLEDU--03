import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../utils/progress_utils.dart';

class StatusBadge extends StatelessWidget {
  final String label;
  final Color textColor;
  final Color backgroundColor;
  final IconData? icon;

  const StatusBadge({
    super.key,
    required this.label,
    required this.textColor,
    required this.backgroundColor,
    this.icon,
  });

  factory StatusBadge.fromTopicStatus(TopicStatus status) {
    switch (status) {
      case TopicStatus.completed:
        return const StatusBadge(
          label: 'Completed',
          textColor: AppTheme.statusSafe,
          backgroundColor: AppTheme.statusSafeBg,
          icon: Icons.check_circle_outline,
        );
      case TopicStatus.inProgress:
        return const StatusBadge(
          label: 'In Progress',
          textColor: AppTheme.statusWarning,
          backgroundColor: AppTheme.statusWarningBg,
          icon: Icons.timelapse,
        );
      case TopicStatus.notStarted:
        return const StatusBadge(
          label: 'Not Started',
          textColor: AppTheme.statusInactive,
          backgroundColor: AppTheme.statusInactiveBg,
          icon: Icons.radio_button_unchecked,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: textColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
