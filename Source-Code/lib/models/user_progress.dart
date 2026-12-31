import 'quiz_models.dart';

class UserProgress {
  const UserProgress({
    this.learnedPosterIds = const {},
    this.viewedPosterIds = const {},
    this.bookmarkedPosterIds = const {},
    this.quizHistory = const [],
    this.streakDays = 0,
    this.lastActiveDate,
  });

  final Set<String> learnedPosterIds;
  final Set<String> viewedPosterIds;
  final Set<String> bookmarkedPosterIds;
  final List<QuizAttempt> quizHistory;
  final int streakDays;
  final DateTime? lastActiveDate;

  UserProgress copyWith({
    Set<String>? learnedPosterIds,
    Set<String>? viewedPosterIds,
    Set<String>? bookmarkedPosterIds,
    List<QuizAttempt>? quizHistory,
    int? streakDays,
    DateTime? lastActiveDate,
  }) {
    return UserProgress(
      learnedPosterIds: learnedPosterIds ?? this.learnedPosterIds,
      viewedPosterIds: viewedPosterIds ?? this.viewedPosterIds,
      bookmarkedPosterIds: bookmarkedPosterIds ?? this.bookmarkedPosterIds,
      quizHistory: quizHistory ?? this.quizHistory,
      streakDays: streakDays ?? this.streakDays,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
    );
  }

  Map<String, dynamic> toJson() => {
        'learnedPosterIds': learnedPosterIds.toList(),
        'viewedPosterIds': viewedPosterIds.toList(),
        'bookmarkedPosterIds': bookmarkedPosterIds.toList(),
        'quizHistory': quizHistory.map((e) => e.toJson()).toList(),
        'streakDays': streakDays,
        'lastActiveDate': lastActiveDate?.toIso8601String(),
      };

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      learnedPosterIds: Set<String>.from(json['learnedPosterIds'] as List? ?? []),
      viewedPosterIds: Set<String>.from(json['viewedPosterIds'] as List? ?? []),
      bookmarkedPosterIds: Set<String>.from(json['bookmarkedPosterIds'] as List? ?? []),
      quizHistory: (json['quizHistory'] as List? ?? [])
          .map((e) => QuizAttempt.fromJson(e as Map<String, dynamic>))
          .toList(),
      streakDays: json['streakDays'] as int? ?? 0,
      lastActiveDate: json['lastActiveDate'] == null
          ? null
          : DateTime.tryParse(json['lastActiveDate'] as String),
    );
  }
}
