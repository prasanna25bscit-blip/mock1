import 'package:material_ui/material_ui.dart';

import '../core/seed_data.dart';
import '../models/safety_poster.dart';
import '../providers/posterly_provider.dart';
import '../routes/app_routes.dart';
import '../widgets/sign_badge.dart';

class PosterDetailScreen extends StatelessWidget {
  const PosterDetailScreen({
    super.key,
    required this.poster,
  });

  final SafetyPoster poster;

  @override
  Widget build(BuildContext context) {
    final controller = PosterlyScope.of(context);
    final theme = Theme.of(context);
    final isLearned = controller.isLearned(poster.id);
    final isBookmarked = controller.isBookmarked(poster.id);

    final allPosters = SeedData.posters;
    final currentIndex = allPosters.indexWhere((p) => p.id == poster.id);
    final nextPoster = allPosters[(currentIndex + 1) % allPosters.length];

    return Scaffold(
      appBar: AppBar(
        title: Text(poster.category.label),
        actions: [
          IconButton(
            tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark poster',
            icon: Icon(
              isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
            ),
            onPressed: () => controller.toggleBookmark(poster.id),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
            decoration: BoxDecoration(
              color: poster.signType.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: poster.signType.color.withValues(alpha: 0.4),
              ),
            ),
            child: Column(
              children: [
                SignBadge(
                  signType: poster.signType,
                  icon: poster.icon,
                  size: 88,
                ),
                const SizedBox(height: 16),
                Text(
                  poster.title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  poster.signType.label.toUpperCase(),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: poster.signType.color,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sign Color Meaning',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(poster.signType.meaning),
                  const Divider(height: 24),
                  Text(
                    'Why It Matters',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(poster.description),
                  const Divider(height: 24),
                  Text(
                    'Where You See It',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(poster.officeLocationExample),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'What to Do',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: List.generate(poster.actionSteps.length, (index) {
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: index == poster.actionSteps.length - 1 ? 0 : 12,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: theme.colorScheme.primaryContainer,
                          child: Text(
                            '${index + 1}',
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Text(poster.actionSteps[index])),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () => controller.toggleLearned(poster.id),
            icon: Icon(
              isLearned ? Icons.check_circle_rounded : Icons.check_circle_outline,
            ),
            label: Text(isLearned ? 'Marked as Learned' : 'Mark as Learned'),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => AppRoutes.openQuizSession(
                    context,
                    category: poster.category,
                  ),
                  icon: const Icon(Icons.quiz_rounded),
                  label: const Text('Take Quiz'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => PosterDetailScreen(poster: nextPoster),
                      ),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: const Text('Next Poster'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
