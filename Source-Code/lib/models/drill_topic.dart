class DrillTopic {
  final String id;
  final String title;
  final String category;
  final String summary;
  final String iconName;
  final int estimatedMinutes;
  final String riskLevel;
  final List<String> prevention;
  final List<String> readinessSteps;
  final List<String> actions;
  final List<String> examples;
  final List<String> keyPoints;
  final List<String> refs;

  const DrillTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.iconName,
    required this.estimatedMinutes,
    this.riskLevel = 'medium',
    this.prevention = const [],
    this.readinessSteps = const [],
    this.actions = const [],
    this.examples = const [],
    this.keyPoints = const [],
    this.refs = const [],
  });

  factory DrillTopic.fromJson(Map<String, dynamic> json) {
    List<String> stringList(String key) =>
        (json[key] as List<dynamic>? ?? const []).map((e) => e as String).toList();

    return DrillTopic(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      summary: json['summary'] as String? ?? '',
      iconName: json['iconName'] as String? ?? 'shield',
      estimatedMinutes: json['estimatedMinutes'] as int? ?? 5,
      riskLevel: json['riskLevel'] as String? ?? 'medium',
      prevention: stringList('prevention'),
      readinessSteps: stringList('readinessSteps'),
      actions: stringList('actions'),
      examples: stringList('examples'),
      keyPoints: stringList('keyPoints'),
      refs: stringList('refs'),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'summary': summary,
        'iconName': iconName,
        'estimatedMinutes': estimatedMinutes,
        'riskLevel': riskLevel,
        'prevention': prevention,
        'readinessSteps': readinessSteps,
        'actions': actions,
        'examples': examples,
        'keyPoints': keyPoints,
        'refs': refs,
      };
}
