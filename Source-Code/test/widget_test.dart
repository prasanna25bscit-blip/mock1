import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/core/seed_data.dart';
import 'package:rainwater_calculator/providers/posterly_provider.dart';

void main() {
  test('Seed data has unique poster IDs and valid quiz questions', () {
    final posterIds = SeedData.posters.map((p) => p.id).toSet();
    expect(posterIds.length, SeedData.posters.length);

    for (final poster in SeedData.posters) {
      expect(poster.actionSteps, isNotEmpty);
    }

    final questionIds = SeedData.questions.map((q) => q.id).toSet();
    expect(questionIds.length, SeedData.questions.length);

    for (final q in SeedData.questions) {
      expect(posterIds.contains(q.posterId), isTrue);
      expect(q.correctOptionIndex, inInclusiveRange(0, q.options.length - 1));
    }
  });

  testWidgets('Posterly app renders bottom navigation tabs', (tester) async {
    final controller = PosterlyController();
    await tester.pumpWidget(PosterlyApp(controller: controller));

    expect(find.text('Posterly'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Library'), findsOneWidget);
    expect(find.text('Quizzes'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);

    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();
    expect(find.text('Poster Library'), findsOneWidget);
  });
}
