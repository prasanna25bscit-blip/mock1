import 'package:material_ui/material_ui.dart';

import '../models/safety_poster.dart';
import '../providers/posterly_provider.dart';
import '../routes/app_routes.dart';
import '../widgets/sign_badge.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onOpenLibrary,
    required this.onOpenQuizzes,
  });

  final void Function(PosterCategory? category) onOpenLibrary;
  final VoidCallback onOpenQuizzes;

  @override
  Widget build(BuildContext context) {
    final controller = PosterlyScope.of(context);
    final theme = Theme.of(context);
    final posterOfDay = controller.posterOfTheDay;
    final masteryPercent = (controller.overallMastery * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Posterly'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Chip(
              avatar: const Icon(Icons.local_fire_department_rounded, size: 18),
              label: Text('${controller.progress.streakDays}d'),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Stay safe at the office',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Learn workplace safety posters in minutes.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: theme.colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Overall Mastery',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '$masteryPercent%',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: controller.overallMastery,
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${controller.learnedCount} of ${controller.totalPosters} posters learned',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Poster of the Day',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => AppRoutes.openPosterDetail(context, posterOfDay),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    SignBadge(
                      signType: posterOfDay.signType,
                      icon: posterOfDay.icon,
                      size: 64,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            posterOfDay.category.label,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: posterOfDay.signType.color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            posterOfDay.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            posterOfDay.summary,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => onOpenLibrary(null),
                  icon: const Icon(Icons.menu_book_rounded),
                  label: const Text('Browse Library'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: onOpenQuizzes,
                  icon: const Icon(Icons.quiz_rounded),
                  label: const Text('Take a Quiz'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Explore Categories',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: PosterCategory.values.map((category) {
              return ActionChip(
                avatar: Icon(category.icon, size: 18, color: category.accentColor),
                label: Text(category.label),
                onPressed: () => onOpenLibrary(category),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
