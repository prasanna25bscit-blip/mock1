import 'package:material_ui/material_ui.dart';

import '../core/seed_data.dart';
import '../models/safety_poster.dart';
import '../providers/posterly_provider.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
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

    if (!controller.isViewed(poster.id)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.markViewed(poster.id);
      });
    }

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
        padding: AppSpacing.screenPadding,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.section,
              horizontal: AppSpacing.lg,
            ),
            decoration: BoxDecoration(
              color: poster.signType.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppRadius.xl),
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
                const SizedBox(height: AppSpacing.lg),
                Text(
                  poster.title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.xs + 2),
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
          const SizedBox(height: AppSpacing.lg),
          Text('Explanation', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: Padding(
              padding: AppSpacing.cardPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sign Meaning', style: theme.textTheme.titleSmall),
                  const SizedBox(height: AppSpacing.xs),
                  Text(poster.signType.meaning),
                  const Divider(height: AppSpacing.xxl),
                  Text('Why It Matters', style: theme.textTheme.titleSmall),
                  const SizedBox(height: AppSpacing.xs),
                  Text(poster.description),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Preparation Steps', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: Padding(
              padding: AppSpacing.cardPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _BulletRow(
                    icon: Icons.location_on_outlined,
                    text: 'Locate this sign: ${poster.officeLocationExample}',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const _BulletRow(
                    icon: Icons.visibility_outlined,
                    text: 'Review the nearest safe path or equipment before an emergency occurs.',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const _BulletRow(
                    icon: Icons.groups_outlined,
                    text: 'Share the location with new colleagues and office visitors.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Response Guidance', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: Padding(
              padding: AppSpacing.cardPadding,
              child: Column(
                children: List.generate(poster.actionSteps.length, (index) {
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: index == poster.actionSteps.length - 1
                          ? 0
                          : AppSpacing.md,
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
                        const SizedBox(width: AppSpacing.md),
                        Expanded(child: Text(poster.actionSteps[index])),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Office Example', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: Padding(
              padding: AppSpacing.cardPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    poster.officeLocationExample,
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _BulletRow(
                    icon: Icons.check_circle_outline_rounded,
                    iconColor: AppTheme.safeGreen,
                    text: 'Do: ${poster.actionSteps.first}',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const _BulletRow(
                    icon: Icons.cancel_outlined,
                    iconColor: AppTheme.prohibitionRed,
                    text: 'Avoid: Ignoring the sign or blocking access around this area.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          FilledButton.icon(
            onPressed: () => controller.toggleLearned(poster.id),
            icon: Icon(
              isLearned ? Icons.check_circle_rounded : Icons.check_circle_outline,
            ),
            label: Text(isLearned ? 'Marked as Learned' : 'Mark as Learned'),
          ),
          const SizedBox(height: AppSpacing.sm + 2),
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
              const SizedBox(width: AppSpacing.md),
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

class _BulletRow extends StatelessWidget {
  const _BulletRow({
    required this.icon,
    required this.text,
    this.iconColor,
  });

  final IconData icon;
  final String text;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: iconColor),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: Text(text)),
      ],
    );
  }
}
