import 'dart:ui';

import 'package:material_ui/material_ui.dart';

/// A frosted glassmorphism icon container with blur, translucent fill,
/// and a luminous border that adapts to light and dark themes.
class GlassIcon extends StatelessWidget {
  const GlassIcon({
    super.key,
    required this.icon,
    this.color,
    this.size = 48,
    this.isCircular = false,
    this.blurSigma = 10,
    this.semanticLabel,
  });

  final IconData icon;
  final Color? color;
  final double size;
  final bool isCircular;
  final double blurSigma;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = color ?? scheme.primary;
    final radius = isCircular ? size / 2 : size * 0.26;
    final borderRadius = BorderRadius.circular(radius);

    final widget = ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                accent.withValues(alpha: isDark ? 0.30 : 0.22),
                Colors.white.withValues(alpha: isDark ? 0.08 : 0.38),
              ],
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: isDark ? 0.22 : 0.65),
              width: 1.4,
            ),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: isDark ? 0.20 : 0.14),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Icon(
            icon,
            color: accent,
            size: size * 0.50,
          ),
        ),
      ),
    );

    if (semanticLabel == null) return widget;
    return Semantics(
      label: semanticLabel,
      image: true,
      child: ExcludeSemantics(child: widget),
    );
  }
}
