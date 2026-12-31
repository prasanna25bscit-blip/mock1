import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/core/seed_data.dart';
import 'package:rainwater_calculator/models/safety_poster.dart';
import 'package:rainwater_calculator/providers/posterly_provider.dart';

void main() {
  testWidgets('Navigation switches across Home, Library, Quiz, and Saved tabs',
      (tester) async {
    final controller = PosterlyController();
    await tester.pumpWidget(PosterlyApp(controller: controller));

    expect(find.text('Welcome back to Posterly'), findsOneWidget);

    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();
    expect(find.text('Poster Library'), findsOneWidget);

    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Safety Quizzes'), findsOneWidget);

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('Category Mastery'), findsOneWidget);
  });

  testWidgets('Library search filters topics and clear search resets list',
      (tester) async {
    final controller = PosterlyController();
    await tester.pumpWidget(PosterlyApp(controller: controller));

    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Extinguisher');
    await tester.pumpAndSettle();
    expect(find.text('Fire Extinguisher Location'), findsOneWidget);
    expect(find.text('High Voltage Hazard'), findsNothing);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('High Voltage Hazard'), findsOneWidget);
  });

  testWidgets('Opening topic details shows sections and marks viewed/learned',
      (tester) async {
    final controller = PosterlyController();
    await tester.pumpWidget(PosterlyApp(controller: controller));

    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Fire Extinguisher Location'));
    await tester.pumpAndSettle();

    expect(find.text('Explanation'), findsOneWidget);
    expect(find.text('Preparation Steps'), findsOneWidget);
    expect(find.text('Response Guidance'), findsOneWidget);
    expect(find.text('Office Example'), findsOneWidget);
    expect(controller.isViewed('fire_extinguisher'), isTrue);

    await tester.scrollUntilVisible(
      find.text('Mark as Learned'),
      200,
    );
    await tester.tap(find.text('Mark as Learned'));
    await tester.pumpAndSettle();
    expect(controller.isLearned('fire_extinguisher'), isTrue);
    expect(find.text('Marked as Learned'), findsOneWidget);
  });

  testWidgets('Completing a category quiz displays final score and Retry Quiz',
      (tester) async {
    final controller = PosterlyController();
    final questions = SeedData.questionsByCategory(PosterCategory.fireSafety);
    await tester.pumpWidget(PosterlyApp(controller: controller));

    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Fire Safety'));
    await tester.pumpAndSettle();

    for (var i = 0; i < questions.length; i++) {
      final firstOption = find.byType(ListTile).first;
      await tester.tap(firstOption);
      await tester.pumpAndSettle();

      final buttonText =
          i < questions.length - 1 ? 'Next Question' : 'View Results';
      await tester.tap(find.text(buttonText));
      await tester.pumpAndSettle();
    }

    expect(find.text('Quiz Result'), findsOneWidget);
    expect(find.text('Retry Quiz'), findsOneWidget);
    expect(controller.progress.quizHistory.length, 1);
  });
}
