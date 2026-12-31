import 'safety_poster.dart';

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.posterId,
    required this.category,
    required this.prompt,
    required this.options,
    required this.correctOptionIndex,
    required this.explanation,
  });

  final String id;
  final String posterId;
  final PosterCategory category;
  final String prompt;
  final List<String> options;
  final int correctOptionIndex;
  final String explanation;
}

class QuizAttempt {
  const QuizAttempt({
    required this.id,
    required this.category,
    required this.score,
    required this.totalQuestions,
    required this.completedAt,
    required this.missedPosterIds,
  });

  final String id;
  final PosterCategory? category;
  final int score;
  final int totalQuestions;
  final DateTime completedAt;
  final List<String> missedPosterIds;

  double get accuracy => totalQuestions == 0 ? 0 : score / totalQuestions;

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category?.name,
        'score': score,
        'totalQuestions': totalQuestions,
        'completedAt': completedAt.toIso8601String(),
        'missedPosterIds': missedPosterIds,
      };

  factory QuizAttempt.fromJson(Map<String, dynamic> json) {
    final categoryName = json['category'] as String?;
    return QuizAttempt(
      id: json['id'] as String,
      category: categoryName == null
          ? null
          : PosterCategory.values.firstWhere(
              (c) => c.name == categoryName,
              orElse: () => PosterCategory.mandatory,
            ),
      score: json['score'] as int,
      totalQuestions: json['totalQuestions'] as int,
      completedAt: DateTime.parse(json['completedAt'] as String),
      missedPosterIds: List<String>.from(json['missedPosterIds'] as List? ?? []),
    );
  }
}
