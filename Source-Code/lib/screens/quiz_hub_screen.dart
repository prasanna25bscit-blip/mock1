import 'package:material_ui/material_ui.dart';

import '../core/seed_data.dart';
import '../models/safety_poster.dart';
import '../providers/posterly_provider.dart';
import '../routes/app_routes.dart';

class QuizHubScreen extends StatelessWidget {
  const QuizHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PosterlyScope.of(context);
    final theme = Theme.of(context);
    final avgAccuracy = (controller.averageQuizAccuracy * 100).round();

    return Scaffold(
      appBar: AppBar(title: const Text('Safety Quizzes')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: theme.colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quick Random Quiz',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '5 mixed questions • Avg accuracy: $avgAccuracy%',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  FilledButton(
                    onPressed: () => AppRoutes.openQuizSession(context),
                    child: const Text('Start'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'By Category',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          ...PosterCategory.values.map((category) {
            final count = SeedData.questionsByCategory(category).length;
            final best = controller.bestAttemptForCategory(category);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: category.accentColor.withValues(alpha: 0.14),
                    child: Icon(category.icon, color: category.accentColor),
                  ),
                  title: Text(
                    category.label,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    best == null
                        ? '$count questions • Not attempted yet'
                        : '$count questions • Best: ${best.score}/${best.totalQuestions}',
                  ),
                  trailing: const Icon(Icons.play_arrow_rounded),
                  onTap: () =>
                      AppRoutes.openQuizSession(context, category: category),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
