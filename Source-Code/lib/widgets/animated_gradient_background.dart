import 'package:material_ui/material_ui.dart';

/// A smooth, theme-aware animated gradient background that respects
/// the user's reduced-motion accessibility setting.
class AnimatedGradientBackground extends StatefulWidget {
  const AnimatedGradientBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  State<AnimatedGradientBackground> createState() =>
      _AnimatedGradientBackgroundState();
}

class _AnimatedGradientBackgroundState extends State<AnimatedGradientBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    if (disableAnimations && _controller.isAnimating) {
      _controller.stop();
    } else if (!disableAnimations && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }

    final startColor =
        scheme.primaryContainer.withValues(alpha: isDark ? 0.30 : 0.45);
    final midColor = scheme.surface;
    final endColor =
        scheme.secondaryContainer.withValues(alpha: isDark ? 0.24 : 0.34);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_controller.value);
        final begin = Alignment.lerp(
          const Alignment(-1.0, -1.0),
          const Alignment(-0.2, -1.0),
          t,
        )!;
        final end = Alignment.lerp(
          const Alignment(1.0, 1.0),
          const Alignment(0.2, 1.0),
          t,
        )!;

        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: begin,
              end: end,
              colors: [startColor, midColor, endColor],
            ),
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
