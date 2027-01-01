import 'package:material_ui/material_ui.dart';

import '../data/sample_drill_topics.dart';
import '../models/drill_topic.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/status_badge.dart';

class TopicListScreen extends StatefulWidget {
  final AppState appState;
  final ValueChanged<DrillTopic> onTopicSelected;

  const TopicListScreen({
    super.key,
    required this.appState,
    required this.onTopicSelected,
  });

  @override
  State<TopicListScreen> createState() => _TopicListScreenState();
}

class _TopicListScreenState extends State<TopicListScreen> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'All';

  List<String> get _categories {
    final cats = sampleDrillTopics.map((t) => t.category).toSet().toList()..sort();
    return ['All', ...cats];
  }

  List<DrillTopic> get _filteredTopics {
    final query = _searchController.text.trim().toLowerCase();
    return sampleDrillTopics.where((topic) {
      final matchesCategory =
          _selectedCategory == 'All' || topic.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          topic.title.toLowerCase().contains(query) ||
          topic.summary.toLowerCase().contains(query) ||
          topic.category.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  IconData _iconForTopic(String iconName) {
    switch (iconName) {
      case 'local_fire_department':
        return Icons.local_fire_department;
      case 'waves':
        return Icons.waves;
      case 'lock':
        return Icons.lock_outline;
      case 'exit_to_app':
        return Icons.exit_to_app;
      case 'medical_services':
        return Icons.medical_services_outlined;
      case 'thunderstorm':
        return Icons.thunderstorm_outlined;
      default:
        return Icons.shield_outlined;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.appState,
      builder: (context, _) {
        final topics = _filteredTopics;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Safety Drills'),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search drills...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                  ),
                ),
              ),
              SizedBox(
                height: 44,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final isSelected = category == _selectedCategory;
                    return ChoiceChip(
                      label: Text(category),
                      selected: isSelected,
                      selectedColor: AppTheme.safetyNavy,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : AppTheme.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                      onSelected: (_) {
                        setState(() {
                          _selectedCategory = category;
                        });
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: topics.isEmpty
                    ? const Center(
                        child: Text(
                          'No matching drills found.',
                          style: TextStyle(color: AppTheme.textSecondary),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                        itemCount: topics.length,
                        itemBuilder: (context, index) {
                          final topic = topics[index];
                          final isBookmarked = widget.appState.isBookmarked(topic.id);
                          final status = widget.appState.getStatusForTopic(topic.id);

                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () => widget.onTopicSelected(topic),
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          backgroundColor: AppTheme.statusInfoBg,
                                          child: Icon(
                                            _iconForTopic(topic.iconName),
                                            color: AppTheme.safetyNavy,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                topic.title,
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppTheme.textPrimary,
                                                ),
                                              ),
                                              Text(
                                                '${topic.category} • ${topic.estimatedMinutes} min',
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: AppTheme.textSecondary,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        IconButton(
                                          icon: Icon(
                                            isBookmarked ? Icons.star : Icons.star_border,
                                            color: isBookmarked
                                                ? AppTheme.safetyOrange
                                                : AppTheme.textSecondary,
                                          ),
                                          onPressed: () =>
                                              widget.appState.toggleBookmark(topic.id),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      topic.summary,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: AppTheme.textSecondary,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    StatusBadge.fromTopicStatus(status),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
