import 'package:material_ui/material_ui.dart';

import '../core/seed_data.dart';
import '../models/safety_poster.dart';
import '../providers/posterly_provider.dart';
import '../routes/app_routes.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PosterlyScope.of(context);
    final theme = Theme.of(context);
    final bookmarks = controller.progress.bookmarkedPosterIds
        .map(SeedData.findPosterById)
        .whereType<SafetyPoster>()
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Category Mastery',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: PosterCategory.values.map((category) {
                  final mastery = controller.categoryMastery(category);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(category.label),
                            Text('${(mastery * 100).round()}%'),
                          ],
                        ),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: mastery,
                            minHeight: 7,
                            color: category.accentColor,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Bookmarked Posters (${bookmarks.length})',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          if (bookmarks.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('Bookmark any poster to review it quickly here.'),
              ),
            )
          else
            ...bookmarks.map(
              (poster) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: ListTile(
                    leading: Icon(poster.icon, color: poster.signType.color),
                    title: Text(poster.title),
                    subtitle: Text(poster.category.label),
                    trailing: IconButton(
                      tooltip: 'Remove from Saved',
                      icon: const Icon(Icons.bookmark_remove_rounded),
                      onPressed: () {
                        controller.toggleBookmark(poster.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Removed "${poster.title}" from Saved'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                    onTap: () => AppRoutes.openPosterDetail(context, poster),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 20),
          Text(
            'Recent Quiz History',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          if (controller.progress.quizHistory.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('Complete a quiz to track your scores here.'),
              ),
            )
          else
            ...controller.progress.quizHistory.take(5).map(
                  (attempt) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: ListTile(
                        leading: const Icon(Icons.quiz_rounded),
                        title: Text(
                          attempt.category?.label ?? 'Random Safety Quiz',
                        ),
                        subtitle: Text(
                          '${attempt.completedAt.day}/${attempt.completedAt.month}/${attempt.completedAt.year}',
                        ),
                        trailing: Text(
                          '${attempt.score}/${attempt.totalQuestions}',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
