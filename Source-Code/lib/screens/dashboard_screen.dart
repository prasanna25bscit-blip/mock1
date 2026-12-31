import 'package:material_ui/material_ui.dart';

import '../core/seed_data.dart';
import '../models/safety_poster.dart';
import '../providers/posterly_provider.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../widgets/sign_badge.dart';
import 'about_screen.dart';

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

    final featuredTopics = <({String title, String subtitle, PosterCategory category, IconData icon})>[
      (
        title: 'Fire Evacuation',
        subtitle: 'Exit routes & alarm steps',
        category: PosterCategory.fireSafety,
        icon: Icons.local_fire_department_rounded,
      ),
      (
        title: 'Severe Weather',
        subtitle: 'Shelter & safety alerts',
        category: PosterCategory.emergencyExit,
        icon: Icons.thunderstorm_rounded,
      ),
      (
        title: 'First Aid Awareness',
        subtitle: 'Quick injury response',
        category: PosterCategory.firstAid,
        icon: Icons.medical_services_rounded,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Posterly'),
        actions: [
          IconButton(
            tooltip: 'About & Preferences',
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.lg),
            child: Semantics(
              label: '${controller.progress.streakDays} day learning streak',
              child: Chip(
                avatar: const Icon(Icons.local_fire_department_rounded, size: 18),
                label: Text('${controller.progress.streakDays}d'),
                visualDensity: VisualDensity.standard,
              ),
            ),
          ),
        ],
      ),
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: AppTheme.backgroundGradient(context),
        ),
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: AppSpacing.screenPadding,
              children: [
          Text(
            'Welcome back to Posterly',
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Learn workplace safety posters and stay prepared.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Card(
            color: theme.colorScheme.primaryContainer,
            child: Padding(
              padding: AppSpacing.cardPadding,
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
                  const SizedBox(height: AppSpacing.sm),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    child: LinearProgressIndicator(
                      value: controller.overallMastery,
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    '${controller.viewedCount} of ${controller.totalPosters} viewed • ${controller.learnedCount} learned',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    child: LinearProgressIndicator(
                      value: controller.readingProgress,
                      minHeight: 5,
                      color: theme.colorScheme.tertiary,
                      backgroundColor:
                          theme.colorScheme.onPrimaryContainer.withValues(alpha: 0.16),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => onOpenLibrary(null),
                  icon: const Icon(Icons.menu_book_rounded),
                  label: const Text('Library'),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: onOpenQuizzes,
                  icon: const Icon(Icons.quiz_rounded),
                  label: const Text('Start Quiz'),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Featured Safety Topics',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 126,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: featuredTopics.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
              itemBuilder: (context, index) {
                final topic = featuredTopics[index];
                final color = topic.category.accentColor;
                return SizedBox(
                  width: 176,
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        final posters = SeedData.postersByCategory(topic.category);
                        if (posters.isNotEmpty) {
                          AppRoutes.openPosterDetail(context, posters.first);
                        } else {
                          onOpenLibrary(topic.category);
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: color.withValues(alpha: 0.14),
                              child: Icon(topic.icon, color: color, size: 20),
                            ),
                            const Spacer(),
                            Text(
                              topic.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleSmall,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              topic.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Poster of the Day',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => AppRoutes.openPosterDetail(context, posterOfDay),
              child: Padding(
                padding: AppSpacing.cardPadding,
                child: Row(
                  children: [
                    SignBadge(
                      signType: posterOfDay.signType,
                      icon: posterOfDay.icon,
                      size: 64,
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            posterOfDay.category.label,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: posterOfDay.signType.color,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            posterOfDay.title,
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: AppSpacing.xs),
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
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Explore Categories',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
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
        ),
      ),
      ),
    );
  }
}
