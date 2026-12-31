import 'package:material_ui/material_ui.dart';

import 'safety_poster.dart';

export 'quiz_models.dart';
export 'safety_poster.dart';

/// A single actionable instruction inside a safety topic.
class GuidanceStep {
  const GuidanceStep({
    required this.order,
    required this.title,
    required this.instruction,
  });

  final int order;
  final String title;
  final String instruction;

  Map<String, dynamic> toJson() => {
        'order': order,
        'title': title,
        'instruction': instruction,
      };

  factory GuidanceStep.fromJson(Map<String, dynamic> json) {
    return GuidanceStep(
      order: json['order'] as int,
      title: json['title'] as String,
      instruction: json['instruction'] as String,
    );
  }
}

/// A real-world office example contrasting what to do vs. what to avoid.
class SafetyExample {
  const SafetyExample({
    required this.location,
    required this.scenario,
    required this.doAction,
    required this.avoidAction,
  });

  final String location;
  final String scenario;
  final String doAction;
  final String avoidAction;

  Map<String, dynamic> toJson() => {
        'location': location,
        'scenario': scenario,
        'doAction': doAction,
        'avoidAction': avoidAction,
      };

  factory SafetyExample.fromJson(Map<String, dynamic> json) {
    return SafetyExample(
      location: json['location'] as String,
      scenario: json['scenario'] as String,
      doAction: json['doAction'] as String,
      avoidAction: json['avoidAction'] as String,
    );
  }
}

/// A complete workplace safety topic grouping guidance steps and examples.
class SafetyTopic {
  const SafetyTopic({
    required this.id,
    required this.title,
    required this.summary,
    required this.category,
    required this.signType,
    required this.icon,
    required this.guidanceSteps,
    required this.examples,
  });

  final String id;
  final String title;
  final String summary;
  final PosterCategory category;
  final SafetySignType signType;
  final IconData icon;
  final List<GuidanceStep> guidanceSteps;
  final List<SafetyExample> examples;
}
