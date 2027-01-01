class DrillTopic {
  final String id;
  final String title;
  final String category;
  final String description;
  final String iconName;
  final int estimatedMinutes;
  final List<String> keySteps;
  final String riskLevel;

  const DrillTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.iconName,
    required this.estimatedMinutes,
    required this.keySteps,
    this.riskLevel = 'medium',
  });

  factory DrillTopic.fromJson(Map<String, dynamic> json) {
    return DrillTopic(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      iconName: json['iconName'] as String? ?? 'shield',
      estimatedMinutes: json['estimatedMinutes'] as int? ?? 5,
      keySteps: (json['keySteps'] as List<dynamic>? ?? const [])
          .map((e) => e as String)
          .toList(),
      riskLevel: json['riskLevel'] as String? ?? 'medium',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'description': description,
        'iconName': iconName,
        'estimatedMinutes': estimatedMinutes,
        'keySteps': keySteps,
        'riskLevel': riskLevel,
      };
}
