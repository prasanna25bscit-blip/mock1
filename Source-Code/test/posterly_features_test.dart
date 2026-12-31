import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/core/seed_data.dart';
import 'package:rainwater_calculator/models/safety_models.dart';
import 'package:rainwater_calculator/models/user_progress.dart';
import 'package:rainwater_calculator/providers/posterly_provider.dart';

void main() {
  group('Data passing & serialization', () {
    test('GuidanceStep and SafetyExample round-trip through JSON', () {
      const step = GuidanceStep(
        order: 1,
        title: 'Raise Alarm',
        instruction: 'Press the nearest red call point.',
      );
      final restoredStep = GuidanceStep.fromJson(step.toJson());
      expect(restoredStep.order, 1);
      expect(restoredStep.title, 'Raise Alarm');
      expect(restoredStep.instruction, 'Press the nearest red call point.');

      const example = SafetyExample(
        location: 'Elevator Lobby',
        scenario: 'Fire alarm rings.',
        doAction: 'Use the stairwell.',
        avoidAction: 'Do not use the lift.',
      );
      final restoredExample = SafetyExample.fromJson(example.toJson());
      expect(restoredExample.location, 'Elevator Lobby');
      expect(restoredExample.doAction, 'Use the stairwell.');
    });

    test('UserProgress round-trips bookmarks, viewed, learned, and quiz history', () {
      final attempt = QuizAttempt(
        id: 'attempt-1',
        category: PosterCategory.fireSafety,
        score: 2,
        totalQuestions: 2,
        completedAt: DateTime(2026, 12, 31, 10, 0),
        missedPosterIds: const [],
      );

      final progress = UserProgress(
        learnedPosterIds: const {'fire_extinguisher'},
        viewedPosterIds: const {'fire_extinguisher', 'high_voltage'},
        bookmarkedPosterIds: const {'emergency_exit'},
        quizHistory: [attempt],
        streakDays: 3,
        lastActiveDate: DateTime(2026, 12, 31),
      );

      final decoded = UserProgress.fromJson(progress.toJson());
      expect(decoded.learnedPosterIds, {'fire_extinguisher'});
      expect(decoded.viewedPosterIds, {'fire_extinguisher', 'high_voltage'});
      expect(decoded.bookmarkedPosterIds, {'emergency_exit'});
      expect(decoded.streakDays, 3);
      expect(decoded.quizHistory.length, 1);
      expect(decoded.quizHistory.first.category, PosterCategory.fireSafety);
      expect(decoded.quizHistory.first.accuracy, 1.0);
    });
  });

  group('Bookmarking & progress tracking', () {
    test('toggleBookmark adds and removes poster IDs', () async {
      final controller = PosterlyController();
      expect(controller.isBookmarked('fire_extinguisher'), isFalse);

      await controller.toggleBookmark('fire_extinguisher');
      expect(controller.isBookmarked('fire_extinguisher'), isTrue);

      await controller.toggleBookmark('fire_extinguisher');
      expect(controller.isBookmarked('fire_extinguisher'), isFalse);
    });

    test('markViewed tracks unique views and updates readingProgress', () async {
      final controller = PosterlyController();
      expect(controller.viewedCount, 0);
      expect(controller.readingProgress, 0);

      await controller.markViewed('fire_extinguisher');
      await controller.markViewed('fire_extinguisher'); // duplicate ignored
      expect(controller.viewedCount, 1);
      expect(controller.isViewed('fire_extinguisher'), isTrue);
      expect(
        controller.readingProgress,
        closeTo(1 / SeedData.posters.length, 0.0001),
      );
    });

    test('toggleLearned updates overallMastery and categoryMastery', () async {
      final controller = PosterlyController();
      final fireCount = SeedData.postersByCategory(PosterCategory.fireSafety).length;

      await controller.toggleLearned('fire_extinguisher');
      expect(controller.learnedCount, 1);
      expect(
        controller.categoryMastery(PosterCategory.fireSafety),
        closeTo(1 / fireCount, 0.0001),
      );

      await controller.toggleLearned('fire_extinguisher');
      expect(controller.learnedCount, 0);
      expect(controller.overallMastery, 0);
    });
  });

  group('Quiz scoring', () {
    test('recordQuizAttempt tracks average accuracy and best category score', () async {
      final controller = PosterlyController();
      final attempt1 = QuizAttempt(
        id: 'a1',
        category: PosterCategory.electrical,
        score: 1,
        totalQuestions: 2,
        completedAt: DateTime(2026, 12, 30),
        missedPosterIds: const ['high_voltage'],
      );
      final attempt2 = QuizAttempt(
        id: 'a2',
        category: PosterCategory.electrical,
        score: 2,
        totalQuestions: 2,
        completedAt: DateTime(2026, 12, 31),
        missedPosterIds: const [],
      );

      await controller.recordQuizAttempt(attempt1);
      await controller.recordQuizAttempt(attempt2);

      expect(controller.averageQuizAccuracy, closeTo(0.75, 0.0001));
      final best = controller.bestAttemptForCategory(PosterCategory.electrical);
      expect(best, isNotNull);
      expect(best!.id, 'a2');
      expect(best.score, 2);
    });
  });
}
