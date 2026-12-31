import 'package:material_ui/material_ui.dart';

import '../core/seed_data.dart';
import '../models/quiz_models.dart';
import '../models/safety_poster.dart';
import '../routes/app_routes.dart';

class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({
    super.key,
    required this.attempt,
  });

  final QuizAttempt attempt;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percent = (attempt.accuracy * 100).round();
    final passed = percent >= 70;

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Result')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: (passed ? Colors.green : Colors.orange).withValues(alpha: 0.12),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
              child: Column(
                children: [
                  Icon(
                    passed ? Icons.emoji_events_rounded : Icons.school_rounded,
                    size: 56,
                    color: passed ? Colors.green.shade700 : Colors.orange.shade700,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${attempt.score} / ${attempt.totalQuestions}',
                    style: theme.textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$percent% accuracy • ${attempt.category?.label ?? 'Random Quiz'}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          if (attempt.missedPosterIds.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              'Review Missed Posters',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            ...attempt.missedPosterIds.map((id) {
              final poster = SeedData.findPosterById(id);
              if (poster == null) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: ListTile(
                    leading: Icon(poster.icon, color: poster.signType.color),
                    title: Text(poster.title),
                    subtitle: Text(poster.category.label),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => AppRoutes.openPosterDetail(context, poster),
                  ),
                ),
              );
            }),
          ],
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () => AppRoutes.openQuizSession(
              context,
              category: attempt.category,
              replace: true,
            ),
            icon: const Icon(Icons.replay_rounded),
            label: const Text('Retry Quiz'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}
