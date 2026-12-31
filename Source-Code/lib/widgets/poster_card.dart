import 'package:material_ui/material_ui.dart';

import '../models/safety_poster.dart';
import '../theme/app_theme.dart';
import 'sign_badge.dart';

class PosterCard extends StatelessWidget {
  const PosterCard({
    super.key,
    required this.poster,
    required this.isLearned,
    required this.isBookmarked,
    required this.onTap,
  });

  final SafetyPoster poster;
  final bool isLearned;
  final bool isBookmarked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusParts = <String>[
      if (isLearned) 'learned',
      if (isBookmarked) 'saved',
    ];
    final semanticLabel = [
      poster.title,
      'Category: ${poster.category.label}',
      'Sign type: ${poster.signType.label}',
      poster.summary,
      if (statusParts.isNotEmpty) statusParts.join(', '),
    ].join('. ');

    return Semantics(
      button: true,
      label: semanticLabel,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md + 2),
            child: Row(
              children: [
                ExcludeSemantics(
                  child: SignBadge(
                    signType: poster.signType,
                    icon: poster.icon,
                    size: 54,
                  ),
                ),
                const SizedBox(width: AppSpacing.md + 2),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: poster.category.accentColor.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                            ),
                            child: Text(
                              poster.category.label,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: poster.category.accentColor,
                              ),
                            ),
                          ),
                          if (isLearned)
                            Icon(
                              Icons.check_circle_rounded,
                              size: 16,
                              color: AppTheme.safeGreen,
                            ),
                          if (isBookmarked)
                            Icon(
                              Icons.bookmark_rounded,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs + 2),
                      Text(
                        poster.title,
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        poster.summary,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const ExcludeSemantics(
                  child: Icon(Icons.chevron_right_rounded),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
